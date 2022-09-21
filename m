From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] treewide: systemdSupport: use lib.meta.availableOn
Date: Wed, 21 Sep 2022 07:10:14 +0000
Message-ID: <192197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192197
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Many packages have some kind of flag indicating whether or not to build with systemd support.  Most of these default to `stdenv.isLinux`, but systemd does not build on (and is marked `broken` for) `isStatic`.  Only a few packages have the needed `&& !isStatic` in the default value for their parameter.

This PR moves the logic for the default value of these flags into `systemd.meta.{platforms,badPlatforms}` and evaluates those conditions using `lib.meta.availableOn`.

This provides three benefits:

1. The default values are set correctly (i.e. including `&& isStatic`)
2. The default values are set consistently
3. The way is paved for any future non-Linux systemd platforms (FreeBSD is reported to have experimental systemd support)

###### Things done

- Built on platform(s)
  - [x] (no post-eval change)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/192197
base-commit: 3f8e0ca3247c1d1c12debaca80024dfcaf28a41e
