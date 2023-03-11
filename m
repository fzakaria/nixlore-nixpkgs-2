From: "blurgyy" <blurgyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.backendStdenv: mismatch with stdenv causes libstdc++ errors
Date: Sat, 11 Mar 2023 03:00:51 +0000
Message-ID: <220341.c1464804950@nixpkgs.nixlore.dev>
In-Reply-To: <220341@nixpkgs.nixlore.dev>
References: <220341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220341#issuecomment-1464804950
X-GitHub-Login: blurgyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @blurgyy can you post the error logs from these failures?

Sure @samuela, here are the logs:

* `jax`

  flake.nix:

  ```nix
  {
    description = "Python environment with jax";
  
    inputs.nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
  
    outputs = { self, nixpkgs, flake-utils, ... }: let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config = {
          allowUnfree = true;
          cudaSupport = true;
        };
      };
    in {
      devShells.${system} = {
        default = pkgs.mkShell {  # impure
          buildInputs = with pkgs; [
            (python3.withPackages (pp: with pp; [
                jax
              ]))
          ];
        };
      };
    };
  }
  ```
  log (last 100 lines):

  ```log
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/fft/_helper.py:3: in <module>
      from ._pocketfft import helper as _helper
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/fft/_pocketfft/__init__.py:3: in <module>
      from .basic import *
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/fft/_pocketfft/basic.py:6: in <module>
      from . import pypocketfft as pfft
  E   ImportError: /nix/store/205vsmbfhq1q2vhgskpqyymqvba4mscp-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/fft/_pocketfft/pypocketfft.cpython-310-x86_64-linux-gnu.so)
  ________________ ERROR collecting tests/scipy_optimize_test.py _________________
  ImportError while importing test module '/build/source/tests/scipy_optimize_test.py'.
  Hint: make sure your test modules/packages have valid Python names.
  Traceback:
  /nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/lib/python3.10/importlib/__init__.py:126: in import_module
      return _bootstrap._gcd_import(name[level:], package, level)
  tests/scipy_optimize_test.py:18: in <module>
      import scipy.optimize
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/optimize/__init__.py:413: in <module>
      from ._linprog import linprog, linprog_verbose_callback
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/optimize/_linprog.py:21: in <module>
      from ._linprog_highs import _linprog_highs
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/optimize/_linprog_highs.py:20: in <module>
      from ._highs._highs_wrapper import _highs_wrapper
  E   ImportError: /nix/store/205vsmbfhq1q2vhgskpqyymqvba4mscp-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/optimize/_highs/_highs_wrapper.cpython-310-x86_64-linux-gnu.so)
  _________________ ERROR collecting tests/scipy_signal_test.py __________________
  ImportError while importing test module '/build/source/tests/scipy_signal_test.py'.
  Hint: make sure your test modules/packages have valid Python names.
  Traceback:
  /nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/lib/python3.10/importlib/__init__.py:126: in import_module
      return _bootstrap._gcd_import(name[level:], package, level)
  tests/scipy_signal_test.py:22: in <module>
      import scipy.signal as osp_signal
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/signal/__init__.py:309: in <module>
      from . import _sigtools, windows
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/signal/windows/__init__.py:41: in <module>
      from ._windows import *
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/signal/windows/_windows.py:7: in <module>
      from scipy import linalg, special, fft as sp_fft
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/__init__.py:211: in __getattr__
      return _importlib.import_module(f'scipy.{name}')
  /nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/lib/python3.10/importlib/__init__.py:126: in import_module
      return _bootstrap._gcd_import(name[level:], package, level)
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/fft/__init__.py:92: in <module>
      from ._helper import next_fast_len
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/fft/_helper.py:3: in <module>
      from ._pocketfft import helper as _helper
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/fft/_pocketfft/__init__.py:3: in <module>
      from .basic import *
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/fft/_pocketfft/basic.py:6: in <module>
      from . import pypocketfft as pfft
  E   ImportError: /nix/store/205vsmbfhq1q2vhgskpqyymqvba4mscp-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/fft/_pocketfft/pypocketfft.cpython-310-x86_64-linux-gnu.so)
  __________________ ERROR collecting tests/scipy_stats_test.py __________________
  ImportError while importing test module '/build/source/tests/scipy_stats_test.py'.
  Hint: make sure your test modules/packages have valid Python names.
  Traceback:
  /nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/lib/python3.10/importlib/__init__.py:126: in import_module
      return _bootstrap._gcd_import(name[level:], package, level)
  tests/scipy_stats_test.py:22: in <module>
      import scipy.stats as osp_stats
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/stats/__init__.py:467: in <module>
      from ._stats_py import *
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/stats/_stats_py.py:46: in <module>
      from . import distributions
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/stats/distributions.py:8: in <module>
      from ._distn_infrastructure import (rv_discrete, rv_continuous, rv_frozen)
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/stats/_distn_infrastructure.py:24: in <module>
      from scipy import optimize
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/__init__.py:211: in __getattr__
      return _importlib.import_module(f'scipy.{name}')
  /nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/lib/python3.10/importlib/__init__.py:126: in import_module
      return _bootstrap._gcd_import(name[level:], package, level)
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/optimize/__init__.py:413: in <module>
      from ._linprog import linprog, linprog_verbose_callback
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/optimize/_linprog.py:21: in <module>
      from ._linprog_highs import _linprog_highs
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/optimize/_linprog_highs.py:20: in <module>
      from ._highs._highs_wrapper import _highs_wrapper
  E   ImportError: /nix/store/205vsmbfhq1q2vhgskpqyymqvba4mscp-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/optimize/_highs/_highs_wrapper.cpython-310-x86_64-linux-gnu.so)
  _________ ERROR collecting tests/third_party/scipy/line_search_test.py _________
  ImportError while importing test module '/build/source/tests/third_party/scipy/line_search_test.py'.
  Hint: make sure your test modules/packages have valid Python names.
  Traceback:
  /nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/lib/python3.10/importlib/__init__.py:126: in import_module
      return _bootstrap._gcd_import(name[level:], package, level)
  tests/third_party/scipy/line_search_test.py:2: in <module>
      import scipy.optimize
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/optimize/__init__.py:413: in <module>
      from ._linprog import linprog, linprog_verbose_callback
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/optimize/_linprog.py:21: in <module>
      from ._linprog_highs import _linprog_highs
  /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/optimize/_linprog_highs.py:20: in <module>
      from ._highs._highs_wrapper import _highs_wrapper
  E   ImportError: /nix/store/205vsmbfhq1q2vhgskpqyymqvba4mscp-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/optimize/_highs/_highs_wrapper.cpython-310-x86_64-linux-gnu.so)
  =========================== short test summary info ============================
  ERROR tests/ode_test.py
  ERROR tests/scipy_fft_test.py
  ERROR tests/scipy_optimize_test.py
  ERROR tests/scipy_signal_test.py
  ERROR tests/scipy_stats_test.py
  ERROR tests/third_party/scipy/line_search_test.py
  ========== 10644 passed, 1085 skipped, 6 errors in 1193.43s (0:19:53) ==========
  /nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
  ```
  Full log: [jax.log](https://github.com/NixOS/nixpkgs/files/10947400/jax.log)

* `optax`

  flake.nix:

  ```nix
  {
    description = "Python environment with jax";
  
    inputs.nixpkgs.url = "github:nixos/nixpkgs/1e383aada51b416c6c27d4884d2e258df201bc11";
  
    outputs = { self, nixpkgs, flake-utils, ... }: let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config = {
          allowUnfree = true;
          cudaSupport = true;
        };
      };
    in {
      devShells.${system} = {
        default = pkgs.mkShell {  # impure
          buildInputs = with pkgs; [
            (python3.withPackages (pp: with pp; let
              jax-nocheck = jax.overridePythonAttrs (o: {
                  doCheck = false;
                });
              chex-fixed = chex.override {
                jax = jax-nocheck;
              };
            in [
                (optax.override { chex = chex-fixed; })
              ]))
          ];
        };
      };
    };
  }
  ```
  log (last 50 lines):

  ```log
  @nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
  pythonRemoveBinBytecodePhase
  @nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
  pythonImportsCheckPhase
  Executing pythonImportsCheckPhase
  Check whether the following modules can be imported: optax
  Traceback (most recent call last):
    File "<string>", line 1, in <module>
    File "<string>", line 1, in <lambda>
    File "/nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/lib/python3.10/importlib/__init__.py", line 126, in import_module
      return _bootstrap._gcd_import(name[level:], package, level)
    File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
    File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
    File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
    File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
    File "<frozen importlib._bootstrap_external>", line 883, in exec_module
    File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
    File "/nix/store/qbwaq1sq7ihlyz2syw2gamvfpx1xjk2w-python3.10-optax-0.1.4/lib/python3.10/site-packages/optax/__init__.py", line 18, in <module>
      from optax._src.alias import adabelief
    File "/nix/store/qbwaq1sq7ihlyz2syw2gamvfpx1xjk2w-python3.10-optax-0.1.4/lib/python3.10/site-packages/optax/_src/alias.py", line 24, in <module>
      from optax._src import factorized
    File "/nix/store/qbwaq1sq7ihlyz2syw2gamvfpx1xjk2w-python3.10-optax-0.1.4/lib/python3.10/site-packages/optax/_src/factorized.py", line 27, in <module>
      from optax._src import utils
    File "/nix/store/qbwaq1sq7ihlyz2syw2gamvfpx1xjk2w-python3.10-optax-0.1.4/lib/python3.10/site-packages/optax/_src/utils.py", line 22, in <module>
      import jax.scipy.stats.norm as multivariate_normal
    File "/nix/store/0vbh981q4bzf58bhqhc5kjr9k8hlv4kn-python3.10-jax-0.4.1/lib/python3.10/site-packages/jax/scipy/stats/__init__.py", line 15, in <module>
      from jax.scipy.stats import bernoulli as bernoulli
    File "/nix/store/0vbh981q4bzf58bhqhc5kjr9k8hlv4kn-python3.10-jax-0.4.1/lib/python3.10/site-packages/jax/scipy/stats/bernoulli.py", line 15, in <module>
      from jax._src.scipy.stats.bernoulli import (
    File "/nix/store/0vbh981q4bzf58bhqhc5kjr9k8hlv4kn-python3.10-jax-0.4.1/lib/python3.10/site-packages/jax/_src/scipy/stats/bernoulli.py", line 16, in <module>
      import scipy.stats as osp_stats
    File "/nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/stats/__init__.py", line 467, in <module>
      from ._stats_py import *
    File "/nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/stats/_stats_py.py", line 46, in <module>
      from . import distributions
    File "/nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/stats/distributions.py", line 8, in <module>
      from ._distn_infrastructure import (rv_discrete, rv_continuous, rv_frozen)
    File "/nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/stats/_distn_infrastructure.py", line 24, in <module>
      from scipy import optimize
    File "/nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/__init__.py", line 211, in __getattr__
      return _importlib.import_module(f'scipy.{name}')
    File "/nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/lib/python3.10/importlib/__init__.py", line 126, in import_module
      return _bootstrap._gcd_import(name[level:], package, level)
    File "/nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/optimize/__init__.py", line 413, in <module>
      from ._linprog import linprog, linprog_verbose_callback
    File "/nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/optimize/_linprog.py", line 21, in <module>
      from ._linprog_highs import _linprog_highs
    File "/nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/optimize/_linprog_highs.py", line 20, in <module>
      from ._highs._highs_wrapper import _highs_wrapper
  ImportError: /nix/store/205vsmbfhq1q2vhgskpqyymqvba4mscp-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/yi7jc5p2mlwb3j37j7gwj15bk45j6xqs-python3.10-scipy-1.9.3/lib/python3.10/site-packages/scipy/optimize/_highs/_highs_wrapper.cpython-310-x86_64-linux-gnu.so)
  ```
  Full log: [optax.log](https://github.com/NixOS/nixpkgs/files/10947388/optax.log)

edit:
I just noticed in `jax`'s test error logs that 5 of 6 errors are related to SciPy, and `optax`'s import error also traces to SciPy (didn't notice these when I got the errors or when I posted the logs here).
