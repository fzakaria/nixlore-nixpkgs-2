From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: appimage-run: Could not initialize GLX (only in 21.11)
Date: Fri, 03 Dec 2021 03:18:03 +0000
Message-ID: <148377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148377
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I just built a new 21.11 derivation using the same `configuration.nix` as my prior 21.05 derivations, with the exception of a few minor updates required by 21.11 patch notes.

I'm trying to run an AppImage using appimage-run (the [Blockstream Green](https://blockstream.com/green/) desktop Bitcoin wallet).  It never had problems in 21.05, but is failing to start in 21.11, with the error "Could not initialize GLX" (full logs linked below).

Reverting to a 21.05 derivation solves the problem and allows it to run.

This may be a problem with the app itself not being compatible with 21.11's GLX, not sure, but reporting just in case.

### Steps To Reproduce

Steps to reproduce the behavior:

1. In NixOS 21.11:
2. Install [appimage-run](https://search.nixos.org/packages?channel=21.11&show=appimage-run&from=0&size=50&sort=relevance&type=packages&query=appimage)
3.  Download the [Blockstream Green](https://blockstream.com/green/) app.
4. Run `appimage-run BlockstreamGreen-x86_64.AppImage`

### Expected behavior

The Blockstream Green GUI app should start in its own window.

### Screenshots

1. [console error log](https://pastebin.com/1CJu66py)
2. [full error log](https://pastebin.com/L88esReC)

### Additional context

### Notify maintainers

@symphorien
@prusnak

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

(for both 21.05 and 21.11)
```
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.20, NixOS, 21.05.4349.09650059d7f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.333896.a640d8394f3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.21, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.333896.a640d8394f3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/appimage/
https://github.com/NixOS/nixpkgs/tree/master/pkgs/tools/package-management/appimage-run
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148377
