From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: llvm_15 (and others)
Date: Tue, 10 Oct 2023 22:53:51 +0000
Message-ID: <260304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260304
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `llvm_15` (also applies at least to `llvm_14` and `llvm_16`)

### Build log

```
: 'RUN: at line 110';   /tmp/nix-build-llvm-15.0.7.drv-1/llvm-src-15.0.7/llvm/build/bin/FileCheck /tmp/nix-build-llvm-15.0.7.drv-1/llvm-src-15.0.7/llvm/test/Other/ChangePrinters/DotCfg/print-changed-dot-cfg.ll -input-file=/tmp/nix-build-llvm-15.0.7.drv-1/llvm-src-15.0.7/llvm/build/test/Other/ChangePrinters/DotCfg/Output/print-changed-dot-cfg.ll.tmp/passes.html --check-prefix=CHECK-DOT-CFG-QUIET-MULT-PASSES-FILTER-FUNC
--
Exit Code: 1

Command Output (stderr):
--
ls: cannot access '/tmp/nix-build-llvm-15.0.7.drv-1/llvm-src-15.0.7/llvm/build/test/Other/ChangePrinters/DotCfg/Output/print-changed-dot-cfg.ll.tmp/*.pdf': No such file or directory
Expected 4 lines, got 1.

--

********************
********************
Failed Tests (1):
  LLVM :: Other/ChangePrinters/DotCfg/print-changed-dot-cfg.ll


Testing Time: 3566.80s
  Skipped          :     7
  Unsupported      :  1617
  Passed           : 48604
  Expectedly Failed:   174
  Failed           :     1
FAILED: CMakeFiles/check-all /tmp/nix-build-llvm-15.0.7.drv-1/llvm-src-15.0.7/llvm/build/CMakeFiles/check-all 
cd /tmp/nix-build-llvm-15.0.7.drv-1/llvm-src-15.0.7/llvm/build && /nix/store/05rvm6pd1vf75y64gnj73gg1cr3021vd-python3-3.10.12-env/bin/python3.10 /tmp/nix-build-llvm-15.0.7.drv-1/llvm-src-15.0.7/llvm/build/./bin/llvm-lit -svj2 --no-progress-bar --param polly_site_config=/tmp/nix-build-llvm-15.0.7.drv-1/llvm-src-15.0.7/llvm/build/tools/polly/test/lit.site.cfg --param polly_unit_site_config=/tmp/nix-build-llvm-15.0.7.drv-1/llvm-src-15.0.7/llvm/build/tools/polly/test/Unit/lit.site.cfg /tmp/nix-build-llvm-15.0.7.drv-1/llvm-src-15.0.7/llvm/build/tools/polly/test /tmp/nix-build-llvm-15.0.7.drv-1/llvm-src-15.0.7/llvm/build/utils/lit /tmp/nix-build-llvm-15.0.7.drv-1/llvm-src-15.0.7/llvm/build/test
ninja: build stopped: subcommand failed.
note: keeping build directory '/tmp/nix-build-llvm-15.0.7.drv-1'
builder for '/nix/store/460gfjdqsp961wzk5h2cppkfyhbrj5z3-llvm-15.0.7.drv' failed with exit code 1
```

### Additional context

This (https://github.com/NixOS/nixpkgs/issues/247801) issue suggests it may be because the sandbox is disabled. Considering that not all platforms support sandbox builds and this particular `print-changed-dot-cfg.ll` seems to reproducibly fail always when building outside of a sandbox, could it be disabled for non-sandbox builds?

### Notify maintainers

@dtzWill @Ericson2314 @lovek323 @primeos @alyssais @RaitoBezarius @rrbutani @sternenseemann 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.0-23-amd64, Debian GNU/Linux, 11 (bullseye), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixpkgs-23.05.4065.3b79cc4bcd9c, nixos-23.05-23.05.4065.3b79cc4bcd9c"`
 - nixpkgs: `/nix/store/7nxyk1qxrsgc84pqxyb6xmlrillay4nh-nixpkgs-23.05.4065.3b79cc4bcd9c/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260304
