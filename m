From: "cherusk" <cherusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: armv6l-linux sd images not building anymore
Date: Thu, 09 Dec 2021 19:05:29 +0000
Message-ID: <149904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149904
X-GitHub-Login: cherusk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The sd-card installer images for armv6l-linux architecture are not building.

Getting error:

> error: attribute 'linuxKernel' missing, at /home/matthias/Projects/heimaut/nix-config/door_bell_raspberry_1/nixpkgs/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix:15:25

### Steps To Reproduce
Steps to reproduce the behavior:
1. setup binfmt of the build system for armv6l-linux
2. `nixpkgs$ nix-build '<nixpkgs/nixos>' -I nixos-config=nixos/modules/installer/sd-card/sd-image-raspberrypi.nix -A config.system.build.sdImage --argstr system armv6l-linux
`

### Expected behavior

nixos/modules/installer/sd-card/sd-image-raspberrypi.nix building as documented.

### Metadata
Build host:

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.71, NixOS, 21.05 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: installer/sd-card/
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/149904
