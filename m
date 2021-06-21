From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: version in /etc/os-release is verbose
Date: Mon, 21 Jun 2021 10:41:42 +0000
Message-ID: <127654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127654
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS version in `/etc/os-release` is way more verbose than [intended](https://www.freedesktop.org/software/systemd/man/os-release.html#Information%20about%20the%20version%20of%20the%20operating%20system) (and in other distros).  One likely consequence is #99677, but the issue is general (I encountered it elsewhere).

We have e.g.:
```ini
VERSION="21.05.git.ad4079ba81d (Okapi)"
VERSION_ID="21.05.git.ad4079ba81d"
```
Others have e.g.:
```ini
VERSION="18.04.5 LTS (Bionic Beaver)"
VERSION_ID="18.04"
```

From a quick glance at [the docs](https://www.freedesktop.org/software/systemd/man/os-release.html#Information%20about%20the%20version%20of%20the%20operating%20system), I'd suggest to move the commit hash to other fields, probably `BUILD_ID`.

_Source: `nixos/modules/misc/version.nix`_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127654
