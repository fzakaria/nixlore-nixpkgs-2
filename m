From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bcachefs multi-device stage-1 waiting
Date: Wed, 29 Dec 2021 08:20:52 +0000
Message-ID: <152569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152569
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
``/dev/sdXX:/dev/sdXX:/dev/sdXX`` is obviously not a valid device in most cases, so it times out and then mounts anyway.
Ideally, we would skip the timer for bcachefs and just mount anyway.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use a multi-device bcachefs root

### Expected behavior
Not having to wait for timeout to mount.

### Additional context
Likely need to add a condition check if the mount/unlock we're waiting on is a colon-seperated line and/or bcachefs, and just skip waiting. (eg: ``/dev/sda1:/dev/sda2:/dev/sda3``)
https://github.com/NixOS/nixpkgs/blob/3239e947d1bfb7cfef6fdc1a88753059d4847aaa/nixos/modules/system/boot/stage-1-init.sh#L85

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.11, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(mado): `"home-manager-21.11, nixos-21.11.334821.d887ac7aee9, nixos-small-21.11.334860.4fe043fcc2e"`
 - channels(root): `"nixos-21.11.334821.d887ac7aee9, home-manager-21.11, nixos-small-21.11.334860.4fe043fcc2e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152569
