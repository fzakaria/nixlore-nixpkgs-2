From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreeCAD and KiCad silently fail to decompress .wrz files
Date: Mon, 25 Sep 2023 19:02:53 +0000
Message-ID: <257313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257313
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

both FreeCAD and KiCad silently fail to decompress gzip compressed VRML (.wrl) (.wrz) files and just show nothing
my concern is for KiCad where i want to compress the .wrl files to minimize package output size
but the (presumably same) issue is also present in FreeCAD and easier to reproduce there (and more relevant to the core functionality)

as a friend of mine managed to reproduce the problem on linux Mint with the flatpak package,
i initially opened [an issue with FreeCAD](https://github.com/FreeCAD/FreeCAD/issues/10803)
however, that lead me to [fixing our appimage-run](https://github.com/NixOS/nixpkgs/pull/257296) and failing to reproduce it with their appimage
this leads me to believe the issue is due to something in Nixpkgs which also occurs in flatpak ([issue filed there](https://github.com/flathub/org.freecad.FreeCAD/issues/11))
(maybe related to build sandboxing or runtime isolation?)

(i'm out of things to try to figure this problem out, but this did stand out to me: `found version "1.3.#define ZLIB_VERSION "1.3""` maybe it's an issue with zlib?)
(note that both programs handle zip (not gzip) compressed STEP files correctly)

### Steps To Reproduce
Steps to reproduce the behavior:
1. open a .wrl file in FreeCAD (e.g.: [simple model from KiCad](https://gitlab.com/kicad/libraries/kicad-packages3D/-/raw/0a94ebca5a5523db9f6474c262ec3c72ea0241bc/Connector_PinHeader_2.54mm.3dshapes/PinHeader_1x01_P2.54mm_Horizontal.wrl?inline=false)) and see it in the main view
2. in FreeCAD, select the opened object, go to Export..., set file type to VRML V2.0, edit extension to .wrz, Save
3. open the newly saved .wrz file in FreeCAD and see nothing in the main view
  - note that a manually generated .wrz (gzipping a .wrl) file yields the same result

### Expected behavior
FreeCAD and KiCad to open .wrz files and display the content

### Notify maintainers

FreeCAD maintainers: @viric @gebner @AndersonTorres 
i'm the KiCad maintainer
no listed zlib maintainer, if you think zlib is involved and know of someone relevant to ping, please do

### Metadata
```console
> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.12, NixOS, 23.11 (Tapir), 23.11.git.f5f4cfbaf5cf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"musnix, nixos, nixos-hardware"`
 - channels(evils): `"home-manager, nixos-unstable, nixpkgs"`
 - nixpkgs: `/home/evils/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257313
