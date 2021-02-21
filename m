From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: smartmontools driverdb hash mismatch
Date: Sun, 21 Feb 2021 11:53:27 +0000
Message-ID: <113894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113894
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

While building the minimal installation iso without using the cache, building smartmontools on 9816b99e71c fails with:

```
hash mismatch in fixed-output derivation '/nix/store/4lcav750phwfc78g048bwjls7lpv5pn5-smartmontools-drivedb.h':
  wanted: sha256:1vj0sv3bgcd0lwk5x450brfyxksa5fn1mjgvmj994ab8spmicc43
  got:    sha256:11n54ycsy512q4linczzj1x3dyj0q4zvh928rq3lqnkg9jh0kbiv
```

Indeed looking at ./pkgs/tools/system/smartmontools/default.nix it looks like the URL should be https://sourceforge.net/p/smartmontools/code/5164/tree/branches/RELEASE_7_2_DRIVEDB/smartmontools/drivedb.h?format=raw and `nix-prefetch-url https://sourceforge.net/p/smartmontools/code/5164/tree/branches/RELEASE_7_2_DRIVEDB/smartmontools/drivedb.h?format=raw` indeed produces 11n54ycsy512q4linczzj1x3dyj0q4zvh928rq3lqnkg9jh0kbiv

This was added in #109566 and seemed fine at that point.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113894
