From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.tensorflow-bin: 2.13.0 -> 2.15.0
Date: Mon, 02 Oct 2023 07:45:16 +0000
Message-ID: <258546.c1742544230@nixpkgs.nixlore.dev>
In-Reply-To: <258546@nixpkgs.nixlore.dev>
References: <258546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258546#issuecomment-1742544230
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the installation fails:
```
AttributeError: module 'ml_dtypes' has no attribute 'float8_e4m3b11'. Did you mean: 'float8_e4m3fn'?
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 883, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/4pcdqpn2asn90qk1r8ckf27bim9g34a4-python3.10-tensorflow-2.14.0/lib/python3.10/site-packages/tensorflow/__init__.py", line 38, in <module>
    from tensorflow.python.tools import module_util as _module_util
  File "/nix/store/4pcdqpn2asn90qk1r8ckf27bim9g34a4-python3.10-tensorflow-2.14.0/lib/python3.10/site-packages/tensorflow/python/__init__.py", line 42, in <module>
    from tensorflow.python.saved_model import saved_model
  File "/nix/store/4pcdqpn2asn90qk1r8ckf27bim9g34a4-python3.10-tensorflow-2.14.0/lib/python3.10/site-packages/tensorflow/python/saved_model/saved_model.py", line 20, in <module>
    from tensorflow.python.saved_model import builder
  File "/nix/store/4pcdqpn2asn90qk1r8ckf27bim9g34a4-python3.10-tensorflow-2.14.0/lib/python3.10/site-packages/tensorflow/python/saved_model/builder.py", line 23, in <module>
    from tensorflow.python.saved_model.builder_impl import _SavedModelBuilder
  File "/nix/store/4pcdqpn2asn90qk1r8ckf27bim9g34a4-python3.10-tensorflow-2.14.0/lib/python3.10/site-packages/tensorflow/python/saved_model/builder_impl.py", line 26, in <module>
    from tensorflow.python.framework import dtypes
  File "/nix/store/4pcdqpn2asn90qk1r8ckf27bim9g34a4-python3.10-tensorflow-2.14.0/lib/python3.10/site-packages/tensorflow/python/framework/dtypes.py", line 39, in <module>
    _np_float8_e5m2 = pywrap_ml_dtypes.float8_e5m2()
TypeError: Unable to convert function return value to a Python type! The signature was
        () -> handle
```
While I don't exactly see the link between the `AttributeError` and the rest of the traceback, I guess that this is related to a recent deprecation in `ml-dtypes`.
Tensorflow [has pinned `ml-dtypes` to 2.0.0](https://github.com/tensorflow/tensorflow/pull/61943).
This has also been reported in [jax](https://github.com/google/jax/issues/17693) and [tensorflow-onnx](https://github.com/onnx/tensorflow-onnx/issues/2245).
