From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.3.10 -> 0.3.12
Date: Tue, 27 Oct 2020 18:26:49 +0000
Message-ID: <101780.c717440602@nixpkgs.nixlore.dev>
In-Reply-To: <101780@nixpkgs.nixlore.dev>
References: <101780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101780#issuecomment-717440602
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this breaks numpy for me, or at least now, it segfaults when running tests with 32 cores
```
store/gvkhgh813chlsvdsnxgwhv72xns08xcp-python3-3.8.6/bin/python3.8 -c 'import numpy; numpy.test("fast", verbose=10)'
builder for '/nix/store/s7azf4dald37gw9sa9shpvvpgldnjwgz-python3.8-numpy-1.19.1.drv' failed with exit code 139
error: build of '/nix/store/s7azf4dald37gw9sa9shpvvpgldnjwgz-python3.8-numpy-1.19.1.drv' failed
3b4cd4f4dacd7db4011e88d819a1ae5acc3f3aff is the first bad commit
commit 3b4cd4f4dacd7db4011e88d819a1ae5acc3f3aff
Author: Griffin Smith <root@gws.fyi>
Date:   Mon Oct 26 13:08:56 2020 -0400

    openblas: 0.3.10 -> 0.3.12

 ...-optimised-aarch64-dgemm_beta-pending-fix.patch | 26 ----------------------
 .../libraries/science/math/openblas/default.nix    |  8 +------
 2 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/development/libraries/science/math/openblas/0001-Disable-optimised-aarch64-dgemm_beta-pending-fix.patch
bisect run success
[11:22:55] jon@nixos ~/projects/nixpkgs ((3b4cd4f4dac...)|BISECTING)
$ git bisect run nix-build -A python3Packages.numpy
```
testing now if turning down the cores helps
