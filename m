From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add package field for the Grocy web-app NixOS module
Date: Tue, 05 Sep 2023 07:06:28 +0000
Message-ID: <253374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253374
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Grocy module does not have any package fields : https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-apps/grocy.nix

I wanted to specify which package to use Grocy 4.0.0 (unstable one) similar to this that I do with Jellyfin :
```nix
{config, pkgs, ...}:
let
  pkgsUnstable = import <nixos-unstable> { config = { allowUnfree = true; }; };
in {
    services.jellyfin.package = pkgsUnstable.jellyfin;
   ...
```
### Steps to reproduce

Try to set services.grocy.package, this will resolve into an error at build time because the grocy module does not have a package field.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.45, NixOS, 23.11 (Tapir), 23.11pre522189.3c15feef7770`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos, nixos-unstable, nixpkgs-unstable"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Here are my channel lists :
```
nixos https://nixos.org/channels/nixpkgs-unstable
nixos-unstable https://nixos.org/channels/nixos-unstable
nixpkgs-unstable https://nixos.org/channels/nixpkgs-unstable
```
Tagging the maintainer of Grocy @n0emis

I'm not sure exactly how I could work around the absence of this field, but maybe there is a way using overlay or overrides, not really sure.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253374
