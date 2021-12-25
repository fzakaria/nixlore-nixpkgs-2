From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.einops tests are broken
Date: Sat, 25 Dec 2021 01:09:11 +0000
Message-ID: <152049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152049
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Package.einops` is effectively broken both in nixos-21.11 and master: tests take too long to finish.

Steps to reproduce:

* Run `nix-shell -p 'python3.withPackages(ps: with ps; [ einops ])'`
* Observe apparently stuck tests

Build log:
```
building '/nix/store/fwm8kamh7hxd88zjq27hzcvkimc9d1cv-python3.9-einops-0.3.2.drv'...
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
Sourcing setuptools-check-hook
unpacking sources
unpacking source archive /nix/store/ly1jyc21vjvkpn52spljywdpxlanc6gm-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test_parsing.py
patching sources
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/einops
copying einops/parsing.py -> build/lib/einops
copying einops/einops.py -> build/lib/einops
copying einops/_backends.py -> build/lib/einops
copying einops/__init__.py -> build/lib/einops
creating build/lib/einops/layers
copying einops/layers/torch.py -> build/lib/einops/layers
copying einops/layers/tensorflow.py -> build/lib/einops/layers
copying einops/layers/keras.py -> build/lib/einops/layers
copying einops/layers/gluon.py -> build/lib/einops/layers
copying einops/layers/chainer.py -> build/lib/einops/layers
copying einops/layers/_weighted_einsum.py -> build/lib/einops/layers
copying einops/layers/__init__.py -> build/lib/einops/layers
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/einops
creating build/bdist.linux-x86_64/wheel/einops/layers
copying build/lib/einops/layers/__init__.py -> build/bdist.linux-x86_64/wheel/einops/layers
copying build/lib/einops/layers/_weighted_einsum.py -> build/bdist.linux-x86_64/wheel/einops/layers
copying build/lib/einops/layers/chainer.py -> build/bdist.linux-x86_64/wheel/einops/layers
copying build/lib/einops/layers/gluon.py -> build/bdist.linux-x86_64/wheel/einops/layers
copying build/lib/einops/layers/keras.py -> build/bdist.linux-x86_64/wheel/einops/layers
copying build/lib/einops/layers/tensorflow.py -> build/bdist.linux-x86_64/wheel/einops/layers
copying build/lib/einops/layers/torch.py -> build/bdist.linux-x86_64/wheel/einops/layers
copying build/lib/einops/__init__.py -> build/bdist.linux-x86_64/wheel/einops
copying build/lib/einops/_backends.py -> build/bdist.linux-x86_64/wheel/einops
copying build/lib/einops/einops.py -> build/bdist.linux-x86_64/wheel/einops
copying build/lib/einops/parsing.py -> build/bdist.linux-x86_64/wheel/einops
running install_egg_info
running egg_info
creating einops.egg-info
writing einops.egg-info/PKG-INFO
writing dependency_links to einops.egg-info/dependency_links.txt
writing top-level names to einops.egg-info/top_level.txt
writing manifest file 'einops.egg-info/SOURCES.txt'
reading manifest file 'einops.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'einops.egg-info/SOURCES.txt'
Copying einops.egg-info to build/bdist.linux-x86_64/wheel/einops-0.3.2-py3.9.egg-info
running install_scripts
adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-x86_64/wheel/einops-0.3.2.dist-info/WHEEL
creating 'dist/einops-0.3.2-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'einops/__init__.py'
adding 'einops/_backends.py'
adding 'einops/einops.py'
adding 'einops/parsing.py'
adding 'einops/layers/__init__.py'
adding 'einops/layers/_weighted_einsum.py'
adding 'einops/layers/chainer.py'
adding 'einops/layers/gluon.py'
adding 'einops/layers/keras.py'
adding 'einops/layers/tensorflow.py'
adding 'einops/layers/torch.py'
adding 'einops-0.3.2.dist-info/LICENSE'
adding 'einops-0.3.2.dist-info/METADATA'
adding 'einops-0.3.2.dist-info/WHEEL'
adding 'einops-0.3.2.dist-info/top_level.txt'
adding 'einops-0.3.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./einops-0.3.2-py3-none-any.whl
Installing collected packages: einops
Successfully installed einops-0.3.2
/build/source
Finished executing pipInstallPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/igdnm1b9jf7w86by0v8d07mqlsvdchyk-python3.9-einops-0.3.2
strip is /nix/store/xiq6j4jsyj351p8q3yw9cg1hdqp9m685-gcc-wrapper-10.3.0/bin/strip
stripping (with command strip and flags -S) in /nix/store/igdnm1b9jf7w86by0v8d07mqlsvdchyk-python3.9-einops-0.3.2/lib
patching script interpreter paths in /nix/store/igdnm1b9jf7w86by0v8d07mqlsvdchyk-python3.9-einops-0.3.2
checking for references to /build/ in /nix/store/igdnm1b9jf7w86by0v8d07mqlsvdchyk-python3.9-einops-0.3.2...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
/build/source/tests/__init__.py:60: UserWarning: backend could not be initialized for tests: <class 'einops._backends.JaxBackend'>
  warnings.warn('backend could not be initialized for tests: {}'.format(backend_type))
:param symbolic: symbolic or imperative frameworks? ... /build/source/tests/__init__.py:60: UserWarning: backend could not be initialized for tests: <class 'einops._backends.JaxBackend'>
  warnings.warn('backend could not be initialized for tests: {}'.format(backend_type))
ok
:param symbolic: symbolic or imperative frameworks? ... ok
tests.test_einsum.test_all ... /build/source/einops/layers/_weighted_einsum.py:49: FutureWarning: WeightedEinsum is experimental feature. API can change in unpredictable and enjoyable ways
  warnings.warn('WeightedEinsum is experimental feature. API can change in unpredictable and enjoyable ways',
/build/source/einops/layers/_weighted_einsum.py:86: UserWarning: WeightedEinsum: weight has no dimensions (means multiplication by a number)
  warnings.warn('WeightedEinsum: weight has no dimensions (means multiplication by a number)')
ok
tests.test_examples.test_rearrange_examples ... 2021-12-24 21:51:44.048870: I tensorflow/core/platform/cpu_feature_guard.cc:151] This TensorFlow binary is optimized with oneAPI Deep Neural Network Library (oneDNN) to use the following CPU instructions in performance-critical operations:  SSE3 SSE4.1 SSE4.2 AVX AVX2 FMA
To enable them in other operations, rebuild TensorFlow with the appropriate compiler flags.
ok
:param symbolic: symbolic or imperative frameworks? ... ok
tests.test_examples.test_pytorch_yolo_fragment ... ok
:param symbolic: symbolic or imperative frameworks? ... ok
tests.test_layers.test_rearrange_imperative ... ok
tests.test_layers.test_rearrange_symbolic ... ok
tests.test_layers.test_reduce_imperative ... /nix/store/sr711v3q725xxiybwnlfx6167s1zhqy4-python3.9-numpy-1.21.2/lib/python3.9/site-packages/numpy/core/_methods.py:52: RuntimeWarning: overflow encountered in reduce
  return umr_prod(a, axis, dtype, out, keepdims, initial, where)
ok
tests.test_layers.test_reduce_symbolic ... ok
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152049
