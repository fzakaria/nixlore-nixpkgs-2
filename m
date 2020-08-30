From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: securefs is broken
Date: Sun, 30 Aug 2020 07:32:08 +0000
Message-ID: <96658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96658
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
securefs doesn't work on Linux >= 5.4. See https://github.com/netheril96/securefs/issues/87 for details. [A fix](https://github.com/netheril96/securefs/commit/e5b9e5d41a6dcdee60ab4a18b46b9a0c6475ba21) was released in 0.11.1 and 0.9.0.

**To Reproduce**
Steps to reproduce the behavior:
1. Try to mount a securefs directory, eg. `securefs mount /mnt/foobar ~/foobar

You'll get `fuse: reading device: Invalid argument` (see the bug report above for discussion about the bug).

**Expected behavior**
The directory gets correctly mounted.

**Notify maintainers**
There are no maintainers in the file. The last person who did a commit was @nckx in 2016. I'd be happy to submit a PR.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.51, NixOS, 20.03.2835.ebf59916232 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20200721_ff314f1`
 - channels(sephi): `""`
 - channels(root): `"nixos-20.03.2835.ebf59916232, nixos-hardware, taxi"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:

pkg: tools/filesystems/securefs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96658
