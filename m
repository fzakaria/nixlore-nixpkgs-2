From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `machinectl pull-tar` doesn't work anymore
Date: Fri, 01 Jan 2021 19:47:45 +0000
Message-ID: <108158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108158
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm unable to pull an image via `machinectl pull-tar` - this used to work in 20.03 IIRC.
The following error is produced (both in the terminal as well as in the journal of `systemd-importd`):

```
Failed to rename to final image name to /var/lib/machines/.tar-https:\x2f\x2fnspawn\x2eorg\x2fstorage\x2fubuntu\x2fbionic\x2ftar\x2fimage\x2etar\x2exz.\x22q9k48qdh3s4\x22: Read-only file system
```

**To Reproduce**
Steps to reproduce the behavior:
1. run `machinectl pull-tar --verify=checksum https://nspawn.org/storage/ubuntu/bionic/tar/image.tar.xz`

**Expected behavior**
The image is pulled just fine and ready to be used.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.18, NixOS, 20.09.2405.e065200fc90 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2405.e065200fc90, nixos-unstable-21.03pre257780.e9158eca70a"`
 - channels(wucke13): `"nixos-unstable-21.03pre246062.420f89ceb26, nixpkgs-unstable-19.09pre170896.6e5caa3f8ac, nixos-unstable-small-19.03pre161392.50bb0afa7ce"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108158
