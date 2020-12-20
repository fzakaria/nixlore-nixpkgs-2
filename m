From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.rider is marked unfree but can be installed
Date: Sun, 20 Dec 2020 11:32:16 +0000
Message-ID: <107250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107250
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I can install 'jetbrains.rider' (from configuration.nix or with `nix-shell -p jetbrains.rider`), even though I have `allowUnfree = false`.

**Additional context**

`nix-shell -p spotify` correctly shows an error message.

`nix repl` suggests the metadata is set correctly:
```
$ nix repl
Welcome to Nix version 2.3.9. Type :? for help.

nix-repl> :l <nixpkgs>                                     
Added 12845 variables.
nix-repl> pkgs.jetbrains.rider.meta.license
{ free = false; fullName = "Unfree"; shortName = "unfree"; }
nix-repl> pkgs.jetbrains.rider.meta.unfree
true
```
Adding `checkMetaRecursively = true` does not seem to help.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107250
