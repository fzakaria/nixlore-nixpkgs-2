From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.plymouth.logo only accepts PNG images
Date: Sat, 29 Oct 2022 01:00:50 +0000
Message-ID: <198368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198368
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

the svg is renamed to png

https://github.com/NixOS/nixpkgs/blob/nixos-22.05/nixos/modules/system/boot/plymouth.nix#L27

### Steps To Reproduce
Steps to reproduce the behavior:

1. Set an SVG for `boot.plymouth.logo`:

```
{ config, pkgs, lib, ... }:

let
  nixowo = pkgs.fetchFromGitHub {
    owner = "TilCreator";
    repo = "NixOwO";
    rev = "d2bc0591d78f95d1659da9d9f5e2f07615075fd7";
    sha256 = "sha256-5H9PRSY77oMABvgNDZ/wBayEBXJTzE9sGeAjkFAqYIQ=";
  };

  nixos_uwu_logo = "${nixowo}/NixOwO_plain.svg";
in
{
  boot.plymouth.logo = nixos_uwu_logo;
}
```

2. rebuild system
3. the svg is renamed to png. that's probably the reason why it's not shown

```
[davidak@gaming:~]$ file /etc/plymouth/logo.png
/etc/plymouth/logo.png: symbolic link to /etc/static/plymouth/logo.png

[davidak@gaming:~]$ file /etc/static/plymouth/logo.png
/etc/static/plymouth/logo.png: symbolic link to /nix/store/vlda9hxhkypv9nmzw2g2293r9l4jn7l8-source/NixOwO_plain.svg
```

### Expected behavior

1. documentation what file format `boot.plymouth.logo` expects in the description
2. being able to use any image file format (automatic converting)

### Workaround

Here is how i do it for now:


```
let
  nixowo = pkgs.fetchFromGitHub {
    owner = "TilCreator";
    repo = "NixOwO";
    rev = "d2bc0591d78f95d1659da9d9f5e2f07615075fd7";
    sha256 = "sha256-5H9PRSY77oMABvgNDZ/wBayEBXJTzE9sGeAjkFAqYIQ=";
  };

  nixowo-icon = pkgs.runCommandLocal "nixowo-icon"
  { nativeBuildInputs = [ pkgs.imagemagick ]; }
  ''
    mkdir $out
    # convert logo to png
    convert -background none ${nixowo}/NixOwO_plain.svg logo.png
    # resize logo
    convert logo.png -resize 256x256 $out/logo.png
  '';
in
{
  boot.plymouth.logo = "${nixowo-icon}/logo.png";
  boot.plymouth.theme = "breeze"; # default is bgrt
}
```

In the first step of automatic convert, the resize should be made configurable, because different themes need different sizes.
Aften that, in another PR, this option can be set by `boot.plymouth.theme`.

### Additional context


### Notify maintainers
@cillianderoiste

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.3, NixOS, 22.05 (Quokka), 22.05.3848.c132d0837df`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198368
