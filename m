From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KeePassXC: Touch ID and Apple Watch unlock support on macOS doesn't work
Date: Sun, 02 Jul 2023 13:23:04 +0000
Message-ID: <241103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241103
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
KeePassXC supports unlocking the database using Touch ID and Apple Watch. This works in the build provided on the upstream GitHub, however in the nixpkgs build, even if enabled it doesn't work.

The build log does consider the features supported:
```
keepassxc> -- Biometry compiler support: TRUE
keepassxc> -- Touch ID compiler support: TRUE
keepassxc> -- Apple watch compiler support: TRUE
```
I haven't looked too much into what would be needed to make this work yet beyond checking the cmake file and build README (I expected detecting these features would fail and it would need additional dependencies, but apparently not).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start KeePassXC on macOS
2. Open database
3. Enable Touch ID support in settings
4. Lock database (e.g. by locking the Mac)
5. Unlock database by hitting enter in empty password box

### Expected behavior
It should prompt for unlocking using Touch ID or a prompt on a connected Apple Watch.

### Screenshots
Upstream's build
https://github.com/NixOS/nixpkgs/assets/3987560/fb84fbeb-39c5-438b-8f09-4e4ea069b5e2

Nixpkgs build
https://github.com/NixOS/nixpkgs/assets/3987560/b8d263cf-e169-4c50-b76d-a15e1cdaeaf6

### Additional context
/

### Notify maintainers

@jonafato @turion @rapenne-s

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.16.1`
 - channels(saiko): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241103
