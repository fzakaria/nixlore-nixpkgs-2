From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tilix fails to build due to dmd
Date: Sat, 14 Nov 2020 19:26:33 +0000
Message-ID: <103829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103829
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

DMD fails to build.

**To Reproduce**
Steps to reproduce the behavior:
1. Try to install Tilix

**Expected behavior**
Tilix installs.

**Additional context**

```
Test runnable/gdb1.d failed.  The logged output:
/build/dmd/generated/linux/release/64/dmd -conf= -m64 -Irunnable -g -fPIC  -odtest_results/runnable -oftest_results/runnable/gdb1_0  runnable/gdb1.d 
gdb test_results/runnable/gdb1_0 --batch -x test_results/runnable/gdb1_0.gdb
Breakpoint 1 at 0x401147: file ../../druntime/import/core/internal/entrypoint.d, line 29.
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/2wrfwfdpklhaqhjxgq6yd257cagdxgph-glibc-2.32/lib/libthread_db.so.1".

Breakpoint 1, main (argc=3, argv=0x7fffffffbd18) at ../../druntime/import/core/internal/entrypoint.d:29
29                  return _d_run_main(argc, argv, &_Dmain);
RESULT=test_results/runnable/gdb1_0.gdb:5: Error in sourced command file:
No symbol "args" in current context.


==============================
Test runnable/gdb1.d failed: expected rc == 0, exited with rc == 1

make[1]: *** [Makefile:156: test_results/runnable/gdb1.d.out] Error 1
make[1]: *** Waiting for unfinished jobs....
 ... runnable/functype.d            -fPIC (-inline -release -g -O)
 ... runnable/funclit.d             -fPIC (-inline -release -g -O)
 ... runnable/foreach4.d            -fPIC (-inline -release -g -O)
make: *** [Makefile:188: start_runnable_tests] Error 2
make: Leaving directory '/build/dmd/test'
builder for '/nix/store/3rqzb0xzy3zbah6y6lz7bik6afzfwwpp-dmd-2.091.1.drv' failed with exit code 2
cannot build derivation '/nix/store/my9kzyqvby7gmjhfb5spw9dgl0ccciw2-tilix-unstable-2019-10-02.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m0v05sr5cq930627vc0ibjmgdypp43fn-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/inhnygpnydxpkx1lk04b8y4znk8dbd0y-nixos-system-austin-laptop-21.03pre251971.a371c107116.drv': 1 dependencies couldn't be built
error: build of '/nix/store/inhnygpnydxpkx1lk04b8y4znk8dbd0y-nixos-system-austin-laptop-21.03pre251971.a371c107116.drv' failed
```

**Notify maintainers**
@ThomasMader @lionello @midchildan @worldofpeace

**Metadata**
```
❯ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/07lc9q70zrw7y9a11rmazbzbr8m4wbqv-bash-interactive-4.4-p23-dev
copying path '/nix/store/07lc9q70zrw7y9a11rmazbzbr8m4wbqv-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.2, NixOS, 21.03pre250162.34ad166a830 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"nixos-21.03pre251971.a371c107116, home-manager"`
 - channels(austin): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
attribute:
  - dmd
  - tilix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103829
