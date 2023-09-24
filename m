From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wine
Date: Sun, 24 Sep 2023 06:49:07 +0000
Message-ID: <257031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257031
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `wine`

### Build log
the relevant part of the log:
```
       error: undefined variable 'x11Support'

       at /nix/store/dnm53mws92y2hy6rrjk8fg4wxlmfr9xn-source/pkgs/applications/emulators/wine/base.nix:81:39:

           80|   ++ lib.optional pulseaudioSupport      pkgs.libpulseaudio
           81|   ++ lib.optional (xineramaSupport && x11Support) pkgs.xorg.libXinerama
             |                                       ^
           82|   ++ lib.optional udevSupport            pkgs.udev
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@avnik @7c6f434c @bendlas @jmc-figueira @reckenrode

@YellowOnion

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.3-zen1, NixOS, 23.11 (Tapir), 23.11.20230919.5ba549e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257031
