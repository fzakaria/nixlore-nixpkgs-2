From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zookeeper: 3.4.12 -> 3.6.2 & assorted changes
Date: Thu, 26 Nov 2020 15:23:25 +0000
Message-ID: <104889.c734357841@nixpkgs.nixlore.dev>
In-Reply-To: <104889@nixpkgs.nixlore.dev>
References: <104889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104889#issuecomment-734357841
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm (also) getting test failures on `darwin x64` for `perl530Packages.NetZooKeeper`, however `perl532Packages.NetZooKeeper` builds/tests OK

```
builder for '/nix/store/xhq0pasg89xjbmalv1mfhs7vscqky927-perl5.30.3-Net-ZooKeeper-0.41.drv' failed with exit code 2; last 10 log lines:
  t/30_connect.t  (Wstat: 512 Tests: 29 Failed: 2)
    Failed tests:  2, 22
    Non-zero exit status: 2
  t/45_class.t    (Wstat: 256 Tests: 47 Failed: 1)
    Failed test:  26
    Non-zero exit status: 1
  Files=11, Tests=445,  2 wallclock secs ( 0.07 usr  0.02 sys +  0.70 cusr  0.49 csys =  1.28 CPU)
  Result: FAIL
  Failed 3/11 test programs. 65/445 subtests failed.
  make: *** [Makefile:1034: test_dynamic] Error 255
cannot build derivation '/nix/store/40wkd932sr14bnlpcsn5hmv60j5w1p70-env.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/40wkd932sr14bnlpcsn5hmv60j5w1p70-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/104889
1 package failed to build:
perl530Packages.NetZooKeeper

4 packages built:
haskellPackages.hzk perl532Packages.NetZooKeeper zookeeper zookeeper_mt
```

Also, ofBorg builds [fail](https://github.com/NixOS/nixpkgs/pull/104889/checks?check_run_id=1459692689) on a test on `linux x64` and `linux aarch64`:

```
  Test Summary Report
  -------------------
  t/35_log.t      (Wstat: 512 Tests: 3 Failed: 2)
    Failed tests:  2-3
    Non-zero exit status: 2
  Files=11, Tests=463,  3 wallclock secs ( 0.11 usr  0.03 sys +  1.29 cusr  0.27 csys =  1.70 CPU)
  Result: FAIL
  Failed 1/11 test programs. 2/463 subtests failed.
  make: *** [Makefile:1034: test_dynamic] Error 255
```

Upstream for [perlPackages.NetZooKeeper](https://github.com/mark-5/p5-net-zookeeper) has some recent patches in master for zookeeper 3.6, this might be an option.
