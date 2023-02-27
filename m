From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gmic errors
Date: Mon, 27 Feb 2023 06:42:17 +0000
Message-ID: <218568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218568
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using gmic, I get the following error for some of the commands:
```
gmic -input IMG.jpg -afre_denoise 1 -output IMG_gmic.jpg

[CImg] *** CImgDisplayException *** CImgDisplay(): No display available.
[gmic]-0./ Start G'MIC interpreter.
[gmic]-0./ Input file 'IMG.jpg' at position 0 (1 image 3840x2160x1x3).
[afre]^_^) denoise: Denoise image [0] using radius=1.
[gmic] *** Error in ./afre_denoise/*repeat/*local/*repeat/*repeat/afre_gui0_fast/*repeat/*local/ *** Unknown command or filename 'nm'; did you mean 'm'?
```
It seems it cannot find the command nm. I tried to install binutils in system packages, to not avail. I could confirm that it is not a gmic issue by using gmic in another distribution.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `gmic -input IMG.jpg -afre_denoise 1 -output IMG_gmic.jpg`

### Expected behavior
gmic runs

### Notify maintainers

@jtojnar @r-ryantm @nek0 @rycee @risicle

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.94, NixOS, 22.11 (Raccoon), 22.11.2720.50c23cd4ff6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(aroun): `""`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218568
