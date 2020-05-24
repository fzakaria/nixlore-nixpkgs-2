From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.compiler.ghcHEAD can not be built on aarch64-linux
Date: Sun, 24 May 2020 02:47:30 +0000
Message-ID: <88738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88738
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When trying to build haskell.compiler.ghcHEAD, I encounter errors in the compilation process.

**To Reproduce**
nix-build '\<nixpkgs\>' -A haskell.compiler.ghcHEAD

**Expected behavior**
It should build, since ghc8101 builds fine.

**Additional context**
```
[...]
for dir in libraries/time/dist-install/build/Data/ libraries/time/dist-install/build/Data/Time/ libraries/time/dist-install/build/Data/Time/Calendar/ libraries/time/dist-install/build/Data/Time/Clock/ libraries/time/dist-install/build/Data/Time/Clock/Internal/ libraries/time/dist-install/build/Data/Time/Format/ libraries/time/dist-install/build/Data/Time/Format/Format/ libraries/time/dist-install/build/Data/Time/Format/Parse/ libraries/time/dist-install/build/Data/Time/LocalTime/Internal/; do if test ! -d $dir; then mkdir -p $dir; fi done
grep -v ' : [a-zA-Z]:/' libraries/time/dist-install/build/.depend-v-p-dyn.haskell.tmp > libraries/time/dist-install/build/.depend-v-p-dyn.haskell.tmp2
rts/Libdw.c:363:6: error: #error "Please implement set_initial_registers() for your arch"
  363 | #    error "Please implement set_initial_registers() for your arch"
      |      ^~~~~
rts/ghc.mk:585: rts/dist/build/.depend-v-p-dyn-l-debug-thr-thr_debug-thr_l-thr_p-debug_dyn-thr_dyn-thr_debug_dyn-l_dyn-thr_l_dyn-thr_debug_p-debug_p.c_asm: No such file or directory
make[1]: *** [rts/ghc.mk:586: rts/dist/build/.depend-v-p-dyn-l-debug-thr-thr_debug-thr_l-thr_p-debug_dyn-thr_dyn-thr_debug_dyn-l_dyn-thr_l_dyn-thr_debug_p-debug_p.c_asm] Error 1
make[1]: *** Waiting for unfinished jobs....
[...]
```
[Source code for rts/Libdw.c](https://gitlab.haskell.org/ghc/ghc/-/blob/master/rts/Libdw.c)

**Notify maintainers**
@MarcWeber @kosmikus @peti

**Metadata**
 - system: `"aarch64-linux"`
 - host os: `Linux 5.7.0-rc6-10+, NixOS, 20.09pre225931.32b8ed73809 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre226148.0f5ce2fac0c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: haskell.compiler.ghcHEAD
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88738
