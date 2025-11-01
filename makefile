# makefile
.PHONY: all clean

all: README.md

README.md: guessinggame.sh
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "This file was generated on: $$(date)" >> README.md
	@echo "" >> README.md
	@echo "Number of lines in guessinggame.sh: $$(wc -l < guessinggame.sh | tr -d ' ')" >> README.md
	@echo "" >> README.md
	@echo "## How to Run" >> README.md
	@echo "" >> README.md
	@echo "Run the script with: \`bash guessinggame.sh\`" >> README.md
	@echo "" >> README.md
	@echo "## Notes" >> README.md
	@echo "" >> README.md
	@echo "- README.md is produced by the Makefile; do not edit it by hand." >> README.md

clean:
	@rm -f README.md
