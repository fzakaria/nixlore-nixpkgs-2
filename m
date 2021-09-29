From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.0.0 -> 6.1.0
Date: Wed, 29 Sep 2021 12:13:00 +0000
Message-ID: <135877.c930118329@nixpkgs.nixlore.dev>
In-Reply-To: <135877@nixpkgs.nixlore.dev>
References: <135877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135877#issuecomment-930118329
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks unstable-small since it removes `makeWrapper` from `nativeBuildInputs`:
```
[…]
Installing /build/qemu-6.1.0/build/pc-bios/descriptors/60-edk2-aarch64.json to /nix/store/78aljrpq41y20kdys3n7p4xyn22d5zaw-qemu-host-cpu-only-for-vm-tests-6.1.0/share/qemu/firmware
Installing /build/qemu-6.1.0/build/pc-bios/descriptors/60-edk2-arm.json to /nix/store/78aljrpq41y20kdys3n7p4xyn22d5zaw-qemu-host-cpu-only-for-vm-tests-6.1.0/share/qemu/firmware
Installing /build/qemu-6.1.0/build/pc-bios/descriptors/60-edk2-i386.json to /nix/store/78aljrpq41y20kdys3n7p4xyn22d5zaw-qemu-host-cpu-only-for-vm-tests-6.1.0/share/qemu/firmware
Installing /build/qemu-6.1.0/build/pc-bios/descriptors/60-edk2-x86_64.json to /nix/store/78aljrpq41y20kdys3n7p4xyn22d5zaw-qemu-host-cpu-only-for-vm-tests-6.1.0/share/qemu/firmware
Installing /build/qemu-6.1.0/pc-bios/keymaps/sl to /nix/store/78aljrpq41y20kdys3n7p4xyn22d5zaw-qemu-host-cpu-only-for-vm-tests-6.1.0/share/qemu/keymaps
Installing /build/qemu-6.1.0/pc-bios/keymaps/sv to /nix/store/78aljrpq41y20kdys3n7p4xyn22d5zaw-qemu-host-cpu-only-for-vm-tests-6.1.0/share/qemu/keymaps
/nix/store/r28nip42zvcr35lsndbgafqa9w4d91n0-stdenv-linux/setup: line 88: makeWrapper: command not found
builder for '/nix/store/apf5d02qslyixcz6x8kzms5sa4l0v0sn-qemu-host-cpu-only-for-vm-tests-6.1.0.drv' failed with exit code 127
```
