From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] git: disable flaky test & patch shebangs in test scripts
Date: Tue, 14 Sep 2021 09:31:23 +0000
Message-ID: <137784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137784
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR disables a flaky test that we encountered recently (https://github.com/NixOS/nixpkgs/commit/64556974b6674338a227d559975c9b4710f6e751#commitcomment-56385360). The test seems to fail unrelated of the actual test inputs and failures purely depend on some property of the derivation that isn't exactly known.

While investigating the flaky test I added patching the shebangs in the test scripts to ensure that we aren't running against the host sandbox provided implementation of /bin/sh. We should always prefer our actual stdenv shell.


###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/137784
base-commit: f38791f082daccf0f2c682d9787309ad927b980b
