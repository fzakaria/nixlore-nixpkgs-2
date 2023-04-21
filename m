From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Fri, 21 Apr 2023 12:25:15 +0000
Message-ID: <227420.c1517755953@nixpkgs.nixlore.dev>
In-Reply-To: <227420@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#issuecomment-1517755953
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea why `python311Packages.openai-triton-bin` is failing to build whereas `python310Packages.openai-triton-bin` is doing fine.
It complains about not finding the `wheel` module...

Log of `nix-buid . -A python310Packages.openai-triton-bin`:```
  checking outputs of '/nix/store/7448m1w6n6qvn8l3fnnsi0jfih9bd3f1-python3.10-triton-2.0.0.drv'...
  Sourcing python-remove-tests-dir-hook
  Sourcing python-catch-conflicts-hook.sh
  Sourcing python-remove-bin-bytecode-hook.sh
  Sourcing wheel setup hook
  Using wheelUnpackPhase
  Sourcing pip-install-hook
  Using pipInstallPhase
  Sourcing python-imports-check-hook.sh
  Using pythonImportsCheckPhase
  Sourcing python-namespaces-hook
  Sourcing python-catch-conflicts-hook.sh
  unpacking sources
  Executing wheelUnpackPhase
  Finished executing wheelUnpackPhase
  patching sources
  configuring
  no configure script, doing nothing
  building
  no Makefile or custom buildPhase, doing nothing
  /build/dist /build
  Unpacking to: unpacked/triton-2.0.0...OK
  Repacking wheel as ./triton-2.0.0-1-cp310-cp310-manylinux2014_x86_64.manylinux_2_17_x86_64.whl...creating './triton-2.0.0-1-cp310-cp310-manylinux2014_x86_64.manylinux_2_17_x86_64.whl' and adding 'unpacked/triton-2.0.0' to it
  adding 'triton/__init__.py'
  adding 'triton/compiler.py'
  adding 'triton/testing.py'
  adding 'triton/utils.py'
  adding 'triton/_C/libtriton.so'
  adding 'triton/impl/__init__.py'
  adding 'triton/impl/base.py'
  adding 'triton/language/__init__.py'
  adding 'triton/language/core.py'
  adding 'triton/language/extern.py'
  adding 'triton/language/libdevice.py'
  adding 'triton/language/random.py'
  adding 'triton/language/semantic.py'
  adding 'triton/ops/__init__.py'
  adding 'triton/ops/cross_entropy.py'
  adding 'triton/ops/flash_attention.py'
  adding 'triton/ops/matmul.py'
  adding 'triton/ops/matmul_perf_model.py'
  adding 'triton/ops/blocksparse/__init__.py'
  adding 'triton/ops/blocksparse/matmul.py'
  adding 'triton/ops/blocksparse/softmax.py'
  adding 'triton/runtime/__init__.py'
  adding 'triton/runtime/autotuner.py'
  adding 'triton/runtime/jit.py'
  adding 'triton/third_party/cuda/bin/ptxas'
  adding 'triton/third_party/cuda/include/cuda.h'
  adding 'triton/third_party/cuda/lib/libdevice.10.bc'
  adding 'triton/tools/__init__.py'
  adding 'triton/tools/aot.py'
  adding 'triton/tools/build_extern.py'
  adding 'triton/tools/disasm.py'
  adding 'triton-2.0.0.dist-info/METADATA'
  adding 'triton-2.0.0.dist-info/WHEEL'
  adding 'triton-2.0.0.dist-info/top_level.txt'
  adding 'triton-2.0.0.dist-info/RECORD'
  OK
  /build
  installing
  Executing pipInstallPhase
  /build/dist /build
  Processing ./triton-2.0.0-1-cp310-cp310-manylinux2014_x86_64.manylinux_2_17_x86_64.whl
  Requirement already satisfied: lit in /nix/store/722h8lw117y0fw427j067a6h5dj33wpc-lit-15.0.6/lib/python3.10/site-packages (from triton==2.0.0) (15.0.6)
  Requirement already satisfied: filelock in /nix/store/74zbf7wf5xjba0ngxmbsfsf31caqbyn9-python3.10-filelock-3.9.0/lib/python3.10/site-packages (from triton==2.0.0) (3.9.0)
  Installing collected packages: triton
  Successfully installed triton-2.0.0
  /build
  Finished executing pipInstallPhase
  pythonOutputDistPhase
  Executing pythonOutputDistPhase
  Finished executing pythonOutputDistPhase
  post-installation fixup
  shrinking RPATHs of ELF executables and libraries in /nix/store/nwmhzm0p2wg9j3cjx97a3v4kaf90j9iv-python3.10-triton-2.0.0
  shrinking /nix/store/nwmhzm0p2wg9j3cjx97a3v4kaf90j9iv-python3.10-triton-2.0.0/lib/python3.10/site-packages/triton/third_party/cuda/bin/ptxas
  shrinking /nix/store/nwmhzm0p2wg9j3cjx97a3v4kaf90j9iv-python3.10-triton-2.0.0/lib/python3.10/site-packages/triton/_C/libtriton.so
  checking for references to /build/ in /nix/store/nwmhzm0p2wg9j3cjx97a3v4kaf90j9iv-python3.10-triton-2.0.0...
  patching script interpreter paths in /nix/store/nwmhzm0p2wg9j3cjx97a3v4kaf90j9iv-python3.10-triton-2.0.0
  shrinking RPATHs of ELF executables and libraries in /nix/store/nmagcixvp61kxgyrjlhjygg76zcz1a15-python3.10-triton-2.0.0-dist
  checking for references to /build/ in /nix/store/nmagcixvp61kxgyrjlhjygg76zcz1a15-python3.10-triton-2.0.0-dist...
  patching script interpreter paths in /nix/store/nmagcixvp61kxgyrjlhjygg76zcz1a15-python3.10-triton-2.0.0-dist
  Executing pythonRemoveTestsDir
  Finished executing pythonRemoveTestsDir
  running install tests
  no Makefile or custom installCheckPhase, doing nothing
  pythonCatchConflictsPhase
  pythonRemoveBinBytecodePhase
  pythonImportsCheckPhase
  Executing pythonImportsCheckPhase
  /nix/store/nwmhzm0p2wg9j3cjx97a3v4kaf90j9iv-python3.10-triton-2.0.0
  ```
Log of `nix-buid . -A python311Packages.openai-triton-bin`:```
  this derivation will be built:
    /nix/store/gfzvy35821v9l6yc0wywdw8x6jxqi0a1-python3.11-triton-2.0.0.drv
  building '/nix/store/gfzvy35821v9l6yc0wywdw8x6jxqi0a1-python3.11-triton-2.0.0.drv'...
  Sourcing python-remove-tests-dir-hook
  Sourcing python-catch-conflicts-hook.sh
  Sourcing python-remove-bin-bytecode-hook.sh
  Sourcing wheel setup hook
  Using wheelUnpackPhase
  Sourcing pip-install-hook
  Using pipInstallPhase
  Sourcing python-imports-check-hook.sh
  Using pythonImportsCheckPhase
  Sourcing python-namespaces-hook
  Sourcing python-catch-conflicts-hook.sh
  unpacking sources
  Executing wheelUnpackPhase
  Finished executing wheelUnpackPhase
  patching sources
  configuring
  no configure script, doing nothing
  building
  no Makefile or custom buildPhase, doing nothing
  /build/dist /build
  /nix/store/hx2c957wpwa6i3fz0wiwhg72sfgq62k1-python3-3.11.2/bin/python3.11: No module named wheel
  /nix/store/5s1yg5l36wzgy1dj0vv1ibarc4g7vrdr-stdenv-linux/setup: line 136: pop_var_context: head of shell_variables not a function context
  ```
