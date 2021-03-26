From: "iosmanthus" <iosmanthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: patch `bluez` to fix device disconnecting issues.
Date: Fri, 26 Mar 2021 06:55:10 +0000
Message-ID: <117663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117663
X-GitHub-Login: iosmanthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`bluez` 5.56 has a [bug](https://github.com/bluez/bluez/issues/113) that causes some Bluetooth devices to disconnect frequently. Archlinux have already released a [hotfix](https://github.com/archlinux/svntogit-packages/commit/674c53af0aaa856e91c8fa73735cd520a312317c#diff-3e341d2d9c67be01819b25b25d5e53ea3cdf3a38d28846cda85a195eb9b7203a) to `bluez` 5.56.

**To Reproduce**
Steps to reproduce the behavior:
1. Upgrade to `bluez` 5.56
2. Connect to `JBL Go 2`, after a while it will disconnect at a random point.

**Additional context**

https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/732#note_849446

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.106, NixOS, 21.05pre277486.f5e8bdd07d1 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre278406.d3f7e969b98"`
 - channels(iosmanthus): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: hardware.bluetooth
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117663
