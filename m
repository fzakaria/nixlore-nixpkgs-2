From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Newly introduced YAML formatter does not allow hexadecimal escapes (or other escapes) in strings
Date: Sun, 06 Sep 2020 20:22:22 +0000
Message-ID: <97310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97310
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
YAML allows for hexadecimal escapes in strings and other escapes. The current `pkgs.formats.yaml` does not allow representing such escapes with its `generate` function.

Every escaped slash is doubled in a string which makes it impossible to represent `"\x0A"` (a valid hexadecimal escape sequence in YAML).

**To Reproduce**
``` nix
nix-repl> builtins.readFile "${(pkgs.formats.yaml { }).generate "test" "\\x0A"}" == "\"\\x0A\""
false
```
**Expected behavior**

I would expect the formatter to apply the same logic as home-manager's alacritty module does
``` nix
nix-repl> builtins.replaceStrings ["\\\\"] ["\\"] (builtins.toJSON "\\x0A")
"\"\\x0A\""
```
**Notify maintainers**

@rycee @Infinisil

**Additional context**

I am currently converting modules definitions in home-manager to use the appropriate `pkgs.formats.{json,yaml,ini}` and I encountered this issue when converting home-manager's alacritty definition to use `pkgs.formats.yaml`'s `generate` function.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97310
