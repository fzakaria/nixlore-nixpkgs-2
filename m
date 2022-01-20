From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rebuilding NixOS on Raspberry Pi 4 fails after commit 4014fb6
Date: Thu, 20 Jan 2022 18:33:37 +0000
Message-ID: <155925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155925
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilding NixOS on Raspberry Pi 4 fails after commit: https://github.com/NixOS/nixpkgs/commit/4014fb6a64bc5f68326fc08cbaa83475db1fae8e (PR #151082)

Errors as:
```
/nix/store/l3lj95gg3fx9amqcywv0qfsabs2nw4nj-raspberrypi-builder.sh: illegal option -- g
usage: /nix/store/l3lj95gg3fx9amqcywv0qfsabs2nw4nj-raspberrypi-builder.sh -c <path-to-default-configuration> [-d <boot-dir>]
warning: error(s) occurred while switching to the new configuration
```
My configuration.nix has:
```
boot.loader.raspberryPi = {
  enable = true;
  version = 4;
  firmwareConfig = ''
    dtparam=sd_poll_once=on
    dtoverlay=vc4_fkms_v3d,cma-256
  '';
};

boot.loader.generic-extlinux-compatible.enable = true;

system.stateVersion = "21.11";
```
Question:
1) Does it affect other Raspberry Pi 4 users (when upgrading past PR #151082)?

@roberth @ncfavier @samueldr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155925
