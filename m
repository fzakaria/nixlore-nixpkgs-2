From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: disable flaky test
Date: Thu, 11 Mar 2021 00:42:58 +0000
Message-ID: <115847.r609301978@nixpkgs.nixlore.dev>
In-Reply-To: <115847@nixpkgs.nixlore.dev>
References: <115847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115847#pullrequestreview-609301978
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, all other tests pass now, including if I rebase on current staging to build 2.30.2.

Previously I also seemed to have failures in `t3910-mac-os-precompose` and `t0021-conversion.sh` on staging and master, but neither seems to fail with this `t5319-multi-pack-index` disabled so :woman_shrugging: 
(sorry, I somehow did not notice that my test failures were different)

My test failures on staging:
```
Test Summary Report
-------------------
t0050-filesystem.sh                              (Wstat: 0 Tests: 11 Failed: 0)
  TODO passed:   9-10
t0021-conversion.sh                              (Wstat: 256 Tests: 30 Failed: 1)
  Failed test:  29
  Non-zero exit status: 1
t3910-mac-os-precompose.sh                       (Wstat: 256 Tests: 24 Failed: 10)
  Failed tests:  1, 4, 6, 8, 11-16
  TODO passed:   23
  Non-zero exit status: 1
Files=913, Tests=22304, 202 wallclock secs ( 9.36 usr  2.09 sys + 525.04 cusr 796.52 csys = 1333.01 CPU)
Result: FAIL
make[1]: *** [Makefile:53: prove] Error 1
make[1]: Leaving directory '/build/git-2.30.2/t'
make: *** [Makefile:2811: test] Error 2
builder for '/nix/store/d4w6vfphip5ql2vmzdd6i8l7wzcyk065-git-2.30.2.drv' failed with exit code 2
error: build of '/nix/store/d4w6vfphip5ql2vmzdd6i8l7wzcyk065-git-2.30.2.drv' failed
```

My test failures on master
```
Test Summary Report
-------------------
t0050-filesystem.sh                              (Wstat: 0 Tests: 11 Failed: 0)
  TODO passed:   9-10
t3910-mac-os-precompose.sh                       (Wstat: 256 Tests: 24 Failed: 10)
  Failed tests:  1, 4, 6, 8, 11-16
  TODO passed:   23
  Non-zero exit status: 1
Files=913, Tests=22299, 242 wallclock secs (10.26 usr  2.54 sys + 620.35 cusr 1002.10 csys = 1635.25 CPU)
Result: FAIL
make[1]: *** [Makefile:53: prove] Error 1
make[1]: Leaving directory '/build/git-2.30.1/t'
make: *** [Makefile:2811: test] Error 2
builder for '/nix/store/y1w75vsqvs33n4bpxnqbgdvwm4y2yjna-git-2.30.1.drv' failed with exit code 2
error: build of '/nix/store/y1w75vsqvs33n4bpxnqbgdvwm4y2yjna-git-2.30.1.drv' failed
```

Reviewed-by: amaxine <amaxine@users.noreply.github.com>
