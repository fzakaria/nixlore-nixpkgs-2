From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libtool: fix shebang-fixing from 2.4.7 version bump
Date: Sun, 21 Aug 2022 06:55:51 +0000
Message-ID: <187694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187694
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Libtool 2.4.7 changed the shebangs in `libtoolize.in` and `ltmain.sh` from `/bin/sh` (which is a special sandbox exception) to `/usr/bin/env sh` (which is not).

My PR (#167071) to bump the libtool version adjusted both of these shebangs, when it should only have adjusted the one in `libtoolize.in`.

`ltmain.sh` is not a script to be *executed* at `libtool`-invocation-time.  It is a script which is *vendored into a release* at `libtoolize`-invocation-time.

Thanks to @trofi for [reporting this](https://github.com/NixOS/nixpkgs/pull/167071#pullrequestreview-1079484605).

###### Things done

- Built on platform(s)
  - [x] powerpc64le-linux
- [x] Tested compilation of many packages that depend on this change
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/187694
base-commit: 2817fc3244259764f0cc204d6b88a36d51d88324
