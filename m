From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coreutils: can't build
Date: Thu, 03 Feb 2022 18:58:03 +0000
Message-ID: <158022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158022
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

I cannot currently update one of my nixos systems, because it wants to build coreutils, and a test on dd fails.

### Steps To Reproduce

I'm advised that most users are able to fetch coreutils without building it. I'm not sure why my system want to build it, so I'm not clear how to reproduce, but `sudo nixos-rebuild switch` is sufficient on my system.

### Expected behavior
A clear and concise description of what you expected to happen.

System update. coreutils needing to build shouldn't be a blocker.

### Screenshots
If applicable, add screenshots to help explain your problem.
```
FAIL: tests/dd/direct
=====================

dd: error reading 'short': Invalid argument
0+0 records in
0+0 records out
0 bytes copied, 9.4146e-05 s, 0.0 kB/s
15+1 records in
15+1 records out
8191 bytes (8.2 kB, 8.0 KiB) copied, 0.0179904 s, 455 kB/s
16+1 records in
16+1 records out
8193 bytes (8.2 kB, 8.0 KiB) copied, 0.0106462 s, 770 kB/s
FAIL tests/dd/direct.sh (exit status: 1)
```
...
```
============================================================================
Testsuite summary for GNU coreutils 8.32
============================================================================
# TOTAL: 621
# PASS:  464
# SKIP:  156
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See ./tests/test-suite.log
Please report to bug-coreutils@gnu.org
============================================================================
make[4]: *** [Makefile:13025: tests/test-suite.log] Error 1
make[4]: Leaving directory '/build/coreutils-8.32'
make[3]: *** [Makefile:13133: check-TESTS] Error 2
make[3]: Leaving directory '/build/coreutils-8.32'
make[2]: *** [Makefile:13388: check-am] Error 2
make[2]: Leaving directory '/build/coreutils-8.32'
make[1]: *** [Makefile:12910: check-recursive] Error 1
make[1]: Leaving directory '/build/coreutils-8.32'
make: *** [Makefile:13390: check] Error 2
error: builder for '/nix/store/x2jjj1fk5j0cyldn8zmgw20cccfcc723-coreutils-8.32.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/l55ccwnwl37yyfzrxqaq3qlwqzdgm0hv-openssl-1.1.1l.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q7x7skram1wzqpni4xx37xb7b69d6lwr-curl-7.76.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rklkl0hm41nijshmj1b08ghr74g3gm36-scout-runtime-0.20211102.0.tar.gz.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mqf640clr4kzadpydwdl1q05mpywjmil-steam-runtime-0.20211102.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jkk12444nyy4rd3bv44r691kwk247a0n-steam-runtime-wrapped.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kqxjp2xshs9g7g5z2fwzkr4q6js8ac0r-steam-run-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vcmnk3w10hpi0crv17sp4a6fzvissjdy-steam-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3858f7z906xk19la3japnhy7vkigm9ln-steam-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/30rzha4ialm99n17m12hmclf0fk8bz0g-steam-run-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d8lkl7hz8r6c3h3yvh3qcqwxxcglbydc-steam-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x97v2s07a9qgvpx0khw6b5ny52jsb0vx-steam.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5rl2yp3x4pn89qc2551mh0r4ax768kji-steam-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bw52acb5kadw0dprw54mr1i0fqqbf4a5-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/012170i9xw3qxi6d32kiqh7nkaw26h15-nixos-system-neumann-21.05.4719.0fd9ee1aa36.drv' failed to build
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.79, NixOS, 21.05.4255.d5b65f812cd (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - channels(root): `"home-manager-21.05, nixos-21.05.4719.0fd9ee1aa36, nixpkgs-21.05.4719.0fd9ee1aa36"`
 - channels(judson): `"home-manager-21.05, nixpkgs-21.05.4719.0fd9ee1aa36"`
 - nixpkgs: `/home/judson/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158022
