From: "ionutnechita" <ionutnechita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: Target specification with 3 components is ambiguous - stuck at old configuration
Date: Sat, 22 Apr 2023 10:56:59 +0000
Message-ID: <227585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227585
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi NixOS Team,

I have a issue with changing an option in the configuration I created in configuration.nix.
I tried to check if I can change the psABI for the nix binary, but now I've stuck it and I can't bring it back to its original state.
I tried to comment, the option to invalidate it, but this does not happen. Syntax errors occur during rebuild.

Is there any possibility to invalidate the option and rebuild with a new generation?

If not, then I should install the OS, because I don't have previous generations saved.

This is option when cause new error:
   nix.settings.system = "x86_64-v3-linux";

configuration.nix (snip):
```
...
{ config, pkgs, ... }:

let
   unstableTarball =
      fetchTarball
         https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz;
in
{
  imports = [ 
     ./hardware-configuration.nix
  ];
  nix.settings.max-jobs = 10;
  nix.settings.system = "x86_64-v3-linux";
...
```


output console with error:
```
nixos-rebuild build 
building Nix...
building the system configuration...
error: Target specification with 3 components is ambiguous
(use '--show-trace' to show detailed location information)
```

file with error(--show-trace option used):
[error-nixos-build1.txt](https://github.com/NixOS/nixpkgs/files/11301132/error-nixos-build1.txt)


Ticket without using template.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227585
