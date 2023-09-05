From: "sixtysecrun" <sixtysecrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: emacs29-macport
Date: Tue, 05 Sep 2023 19:51:23 +0000
Message-ID: <253502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253502
X-GitHub-Login: sixtysecrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *emacs29-macport*

### Build log

```console
error: builder for '/nix/store/cawm1bdc0gb9gz2ya20za9fy2niz6jla-emacs-mac-macport-with-packages-29.1.drv' failed with exit code 1;
       last 1 log lines:
       > cp: cannot stat '/nix/store/63b32jd27qy6kz3mf3114w2qss66w3xy-emacs-mac-macport-29.1/Applications/Emacs.app/Contents/Info.plist': No such file or directory
       For full logs, run 'nix log /nix/store/cawm1bdc0gb9gz2ya20za9fy2niz6jla-emacs-mac-macport-with-packages-29.1.drv'.
```

### Additional context

The emacs is installed using home-manager on MacOS

```nix
{ config, pkgs, ... }:
let
  emacsPackage = pkgs.emacs29-macport;
in
{

  programs.emacs = {
    enable = true;
    package = emacsPackage;
    extraPackages = epkgs: [
      ...
    ];
  };
}
```

Reverting NixOS/nixpkgs@f6a6dc8 back to NixOS/nixpkgs@2160abc fixes the problem.

```nix
{ config, pkgs, ... }:
let
  workingPkgs = import (pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "2160abc3eddbe826b08bcffdb3758763b093f254";
    sha256 = "sha256-65gZ8Fa4EIMGOu5k0+dNiRi/9v2x+M9zDgly7fvDVa4=";
  }) {
    system = "x86_64-darwin";
  };
  emacsPackage = workingPkgs.emacs29-macport;
in
{

  programs.emacs = {
    enable = true;
    package = emacsPackage;
    extraPackages = epkgs: [
      ...
    ];
  };
}
```

### Notify maintainers

@AndersonTorres 


### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - channels(user): `"darwin"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253502
