From: "jkozak" <jkozak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsWithPackagesFromUsePackage fails at build time
Date: Tue, 13 Jun 2023 12:51:06 +0000
Message-ID: <237559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237559
X-GitHub-Login: jkozak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1.  a `configuration.nix` containing something like this
```nix
let
  myEmacs = pkgs.emacsWithPackagesFromUsePackage {
    config = ./init.el;     # this can be empty
    package = pkgs.emacs-unstable;
    alwaysEnsure = true;
  };
  # ...
```
2.  run `nixos-rebuild build --upgrade`
3. fails so
```console
unpacking channels...
building Nix...
building the system configuration...
error: anonymous function at /nix/store/ca2dnwrp8hya3j29hk0m9c7prwpg7fl9-nixos-22.11/nixos/pkgs/top-level/emacs-packages.nix:58:53 called with unexpected argument 'elpaDevelPackages'

       at /nix/store/ca2dnwrp8hya3j29hk0m9c7prwpg7fl9-nixos-22.11/nixos/lib/customisation.nix:72:16:

           71|     let
           72|       result = f origArgs;
             |                ^
           73|
(use '--show-trace' to show detailed location information)
```
### Expected behavior
successful build!

### Other context

This worked fine until a couple of days ago.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.110, NixOS, 22.11 (Raccoon), 22.11.4091.a08e061a4ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(jk): `""`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237559
