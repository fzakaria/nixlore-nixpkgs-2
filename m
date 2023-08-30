From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.qpsolvers: init at 3.4.0
Date: Wed, 30 Aug 2023 15:40:10 +0000
Message-ID: <244532.c1699417512@nixpkgs.nixlore.dev>
In-Reply-To: <244532@nixpkgs.nixlore.dev>
References: <244532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244532#issuecomment-1699417512
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, but the scs test seems to hang on x86_64-linux.🤔

Hmmm... On my laptop all fine:

  nix build .#python3Packages.scs
`
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
Sourcing pytest-check-hook
Using pytestCheckPhase
Removing setuptoolsCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/wd5h7sgdalf727b6938zba0wawi38mvb-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/test/test_solve_random_cone_prob_mkl.py
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing setuptoolsBuildPhase
Namespace(scs=False, gpu=False, mkl=False, openmp=False, float32=False, extraverbose=False, gpu_atrans=True, int32=False, blas64=False)
/nix/store/b7rq6rjxyg23rwx0s8bv6vi7k6kwm3py-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/__init__.py:85: _DeprecatedInstaller: setuptools.installer and fetch_build_eggs are deprecated. Requirements should be satisfied by a PEP 517 installer. If you are using pip, you can try `pip install --use-pep517`.
  dist.fetch_build_eggs(dist.setup_requires)
running bdist_wheel
running build
running build_py
creating build
creating build/lib.linux-x86_64-cpython-310
creating build/lib.linux-x86_64-cpython-310/scs
copying src/__init__.py -> build/lib.linux-x86_64-cpython-310/scs
running build_ext
setup.py:97: DeprecationWarning:

  `numpy.distutils` is deprecated since NumPy 1.23.0, as a result
  of the deprecation of `distutils` itself. It will be removed for
  Python >= 3.12. For older Python versions it will remain present.
  It is recommended to use `setuptools < 60.0` for those Python versions.
  For more details, see:
    https://numpy.org/devdocs/reference/distutils_status_migration.html

  from numpy.distutils.system_info import get_info
blas_armpl_info:
  NOT AVAILABLE
blas_mkl_info:
  NOT AVAILABLE
blis_info:
  NOT AVAILABLE
openblas_info:
    libraries = ['lapack', 'lapacke', 'blas', 'cblas', 'lapack', 'lapacke', 'blas', 'cblas']
    library_dirs = ['/nix/store/amwml0fw056mnqviqf0ps7zc71kzyfx4-lapack-3/lib', '/nix/store/zs7hl4lk9y3wc2pixkincxyq6i35xd84-blas-3/lib']
    language = c
    define_macros = [('HAVE_CBLAS', None)]
    runtime_library_dirs = ['/nix/store/amwml0fw056mnqviqf0ps7zc71kzyfx4-lapack-3/lib', '/nix/store/zs7hl4lk9y3wc2pixkincxyq6i35xd84-blas-3/lib']
blas_opt_info:
    libraries = ['lapack', 'lapacke', 'blas', 'cblas', 'lapack', 'lapacke', 'blas', 'cblas']
    library_dirs = ['/nix/store/amwml0fw056mnqviqf0ps7zc71kzyfx4-lapack-3/lib', '/nix/store/zs7hl4lk9y3wc2pixkincxyq6i35xd84-blas-3/lib']
    language = c
    define_macros = [('HAVE_CBLAS', None)]
    runtime_library_dirs = ['/nix/store/amwml0fw056mnqviqf0ps7zc71kzyfx4-lapack-3/lib', '/nix/store/zs7hl4lk9y3wc2pixkincxyq6i35xd84-blas-3/lib']
lapack_armpl_info:
  NOT AVAILABLE
lapack_mkl_info:
  NOT AVAILABLE
openblas_lapack_info:
    libraries = ['lapack', 'lapacke', 'blas', 'cblas', 'lapack', 'lapacke', 'blas', 'cblas']
    library_dirs = ['/nix/store/amwml0fw056mnqviqf0ps7zc71kzyfx4-lapack-3/lib', '/nix/store/zs7hl4lk9y3wc2pixkincxyq6i35xd84-blas-3/lib']
    language = c
    define_macros = [('HAVE_CBLAS', None)]
    runtime_library_dirs = ['/nix/store/amwml0fw056mnqviqf0ps7zc71kzyfx4-lapack-3/lib', '/nix/store/zs7hl4lk9y3wc2pixkincxyq6i35xd84-blas-3/lib']
lapack_opt_info:
    libraries = ['lapack', 'lapacke', 'blas', 'cblas', 'lapack', 'lapacke', 'blas', 'cblas']
    library_dirs = ['/nix/store/amwml0fw056mnqviqf0ps7zc71kzyfx4-lapack-3/lib', '/nix/store/zs7hl4lk9y3wc2pixkincxyq6i35xd84-blas-3/lib']
    language = c
    define_macros = [('HAVE_CBLAS', None)]
    runtime_library_dirs = ['/nix/store/amwml0fw056mnqviqf0ps7zc71kzyfx4-lapack-3/lib', '/nix/store/zs7hl4lk9y3wc2pixkincxyq6i35xd84-blas-3/lib']
Supported SIMD extensions in this NumPy install:
    baseline = SSE,SSE2,SSE3
    found = SSSE3,SSE41,POPCNT,SSE42,AVX,F16C,FMA3,AVX2
    not found = AVX512F,AVX512CD,AVX512_SKX,AVX512_CLX,AVX512_CNL,AVX512_ICL
Blas info:
{'libraries': ['lapack', 'lapacke', 'blas', 'cblas', 'lapack', 'lapacke', 'blas', 'cblas'], 'library_dirs': ['/nix/store/amwml0fw056mnqviqf0ps7zc71kzyfx4-lapack-3/lib', '/nix/store/zs7hl4lk9y3wc2pixkincxyq6i35xd84-blas-3/lib'], 'language': 'c', 'define_macros': [('HAVE_CBLAS', None)], 'runtime_library_dirs': ['/nix/store/amwml0fw056mnqviqf0ps7zc71kzyfx4-lapack-3/lib', '/nix/store/zs7hl4lk9y3wc2pixkincxyq6i35xd84-blas-3/lib']}
Lapack info:
{'libraries': ['lapack', 'lapacke', 'blas', 'cblas', 'lapack', 'lapacke', 'blas', 'cblas'], 'library_dirs': ['/nix/store/amwml0fw056mnqviqf0ps7zc71kzyfx4-lapack-3/lib', '/nix/store/zs7hl4lk9y3wc2pixkincxyq6i35xd84-blas-3/lib'], 'language': 'c', 'define_macros': [('HAVE_CBLAS', None)], 'runtime_library_dirs': ['/nix/store/amwml0fw056mnqviqf0ps7zc71kzyfx4-lapack-3/lib', '/nix/store/zs7hl4lk9y3wc2pixkincxyq6i35xd84-blas-3/lib']}
/nix/store/b7rq6rjxyg23rwx0s8bv6vi7k6kwm3py-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/command/install.py:34: SetuptoolsDeprecationWarning: setup.py install is deprecated. Use build and pip and other standards-based tools.
  warnings.warn(
Finished executing setuptoolsBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./scs-3.2.3-cp310-cp310-linux_x86_64.whl
Requirement already satisfied: numpy>=1.7 in /nix/store/3ypm1j8qa1prs2xincgxxh2cjr7cdbv6-python3.10-numpy-1.24.2/lib/python3.10/site-packages (from scs==3.2.3) (1.24.2)
Requirement already satisfied: scipy>=0.13.2 in /nix/store/l0jqa20zxqpmnf8s0yggvhgn54xyh23i-python3.10-scipy-1.10.1/lib/python3.10/site-packages (from scs==3.2.3) (1.10.1)
Installing collected packages: scs
Successfully installed scs-3.2.3
/build/source
Finished executing pipInstallPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v58803xygn02h597445k4w6b50wyh7l4-python3.10-scs-3.2.3
shrinking /nix/store/v58803xygn02h597445k4w6b50wyh7l4-python3.10-scs-3.2.3/lib/python3.10/site-packages/_scs_direct.cpython-310-x86_64-linux-gnu.so
shrinking /nix/store/v58803xygn02h597445k4w6b50wyh7l4-python3.10-scs-3.2.3/lib/python3.10/site-packages/_scs_indirect.cpython-310-x86_64-linux-gnu.so
checking for references to /build/ in /nix/store/v58803xygn02h597445k4w6b50wyh7l4-python3.10-scs-3.2.3...
patching script interpreter paths in /nix/store/v58803xygn02h597445k4w6b50wyh7l4-python3.10-scs-3.2.3
stripping (with command strip and flags -S -p) in  /nix/store/v58803xygn02h597445k4w6b50wyh7l4-python3.10-scs-3.2.3/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/4adwy4x82rwfpyf20qv59wd905z12cxg-python3.10-scs-3.2.3-dist
checking for references to /build/ in /nix/store/4adwy4x82rwfpyf20qv59wd905z12cxg-python3.10-scs-3.2.3-dist...
patching script interpreter paths in /nix/store/4adwy4x82rwfpyf20qv59wd905z12cxg-python3.10-scs-3.2.3-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
no Makefile or custom installCheckPhase, doing nothing
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: scs
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
pytestCheckPhase
Executing pytestCheckPhase
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.10.12, pytest-7.2.1, pluggy-1.0.0
rootdir: /build/source
[1mcollecting ... [0m[1m
collecting 5 items                                                             [0m[1m
collected 26 items                                                             [0m

test/test_scs_basic.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                             [ 19%][0m
test/test_scs_object.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                           [ 42%][0m
test/test_scs_rand.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                              [ 61%][0m
test/test_scs_sdp.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                               [ 80%][0m
test/test_solve_random_cone_prob.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                [100%][0m

[32m======================== [32m[1m26 passed[0m[32m in 107.20s (0:01:47)[0m[32m ========================[0m
Finished executing pytestCheckPhase
pytestCheckPhase completed in 1 minutes 54 seconds
@nix { "action": "setPhase", "phase": "pytestcachePhase" }
pytestcachePhase
@nix { "action": "setPhase", "phase": "pytestRemoveBytecodePhase" }
pytestRemoveBytecodePhase
`

Edit: It's run `test/test_scs_rand.py` for very long time and use all my threads when I try `nixpkgs-review pr 244532` 🤔 Maybe we need to disable that test ?
