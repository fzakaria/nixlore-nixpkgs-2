From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kf.solid.backends.fstab: "Couldn't find executable mount in /sbin:/bin:/usr/sbin:/usr/bin"
Date: Tue, 23 Aug 2022 22:26:00 +0000
Message-ID: <188098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188098
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There are hard-coded paths in `src/solid/devices/backends/fstab/fstabhandling.cpp`.

https://github.com/KDE/solid/blob/4c4e130a3d49aae025a04ed0a15c71fb9a218138/src/solid/devices/backends/fstab/fstabhandling.cpp#L276

This should map to the `plasma5Packages.solid` package.

### Steps To Reproduce
Noticed after starting `dolphin` in a terminal and attempting to navigate into a NFS mount.

### Expected behavior
No warning emitted.

### Notify maintainers
@NixOS/qt-kde

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.2, NixOS, 22.11 (Raccoon), 22.11pre402057.13711c9ab9f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(sna): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188098
