From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.generators.toINI cannot generate files without "sections"
Date: Wed, 23 Dec 2020 21:16:45 +0000
Message-ID: <107491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107491
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

According to [this](https://en.wikipedia.org/wiki/INI_file#Sections) `ini` files don't **need** sections.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix repl`
2. `pkgs.lib.generators.toINI {} { foo = "bar"; }` -> `error: value is a string while a set was expected, at /home/aaron/nixpkgs/lib/attrsets.nix:234:39`

**Additional context**
Add any other context about the problem here.

There are at least [a](https://github.com/NixOS/nixpkgs/pull/97553) [few](https://github.com/NixOS/nixpkgs/blob/nixos-20.09/nixos/modules/services/misc/gitea.nix#L12..L17) places that could benefit from `toINI` accepting an attribute set like this:
```
{
  keyWithoutSection = "foo";
  section = {
    keyWithSection = "bar";
  };
```
**Notify maintainers**

ping @Infinisil in case you're feeling generous / this problem appeals to you :heart:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107491
