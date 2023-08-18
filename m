From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Fri, 18 Aug 2023 13:38:25 +0000
Message-ID: <249297.c1683935847@nixpkgs.nixlore.dev>
In-Reply-To: <249297@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#issuecomment-1683935847
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I've decided to just include the CUDA support in this PR for visibility's sake. The package currently successfully builds with `cudaSupport` enabled, but at runtime it'll give the following errors:

`UserWarning: You are using GPU version Paddle, but your CUDA device is not set properly. CPU device will be used by default.` and `ImportError: /[...]/libstdc++.so.6: version 'GLIBCXX_3.4.30' not found (required by /[...]/python3.10/site-packages/scipy/fft/_pocketfft/pypocketfft.cpython-310-x86_64-linux-gnu.so)`

Full trace
```
/nix/store/frrifv1j7cb9ibp8w88yrng5xkvjvikj-python3.10-paddlepaddle_gpu-2.5.0/lib/python3.10/site-packages/paddle/fluid/framework.py:549: UserWarning: You are using GPU version Paddle, but your CUDA device is not set properly. CPU device will be used by default.
  warnings.warn(
Traceback (most recent call last):
  [... user space snipped ...]
    from paddleocr import PaddleOCR
  File "/nix/store/27s1afr4qypglvkgnidvxs53xz01dv2b-python3.10-paddleocr-2.6.1.0/lib/python3.10/site-packages/paddleocr/__init__.py", line 14, in <module>
    from .paddleocr import *
  File "/nix/store/27s1afr4qypglvkgnidvxs53xz01dv2b-python3.10-paddleocr-2.6.1.0/lib/python3.10/site-packages/paddleocr/paddleocr.py", line 42, in <module>
    from tools.infer import predict_system
  File "/nix/store/27s1afr4qypglvkgnidvxs53xz01dv2b-python3.10-paddleocr-2.6.1.0/lib/python3.10/site-packages/paddleocr/tools/infer/predict_system.py", line 32, in <module>
    import tools.infer.predict_rec as predict_rec
  File "/nix/store/27s1afr4qypglvkgnidvxs53xz01dv2b-python3.10-paddleocr-2.6.1.0/lib/python3.10/site-packages/paddleocr/tools/infer/predict_rec.py", line 31, in <module>
    from ppocr.postprocess import build_post_process
  File "/nix/store/27s1afr4qypglvkgnidvxs53xz01dv2b-python3.10-paddleocr-2.6.1.0/lib/python3.10/site-packages/paddleocr/ppocr/postprocess/__init__.py", line 33, in <module>
    from .pg_postprocess import PGPostProcess
  File "/nix/store/27s1afr4qypglvkgnidvxs53xz01dv2b-python3.10-paddleocr-2.6.1.0/lib/python3.10/site-packages/paddleocr/ppocr/postprocess/pg_postprocess.py", line 25, in <module>
    from ppocr.utils.e2e_utils.pgnet_pp_utils import PGNet_PostProcess
  File "/nix/store/27s1afr4qypglvkgnidvxs53xz01dv2b-python3.10-paddleocr-2.6.1.0/lib/python3.10/site-packages/paddleocr/ppocr/utils/e2e_utils/pgnet_pp_utils.py", line 25, in <module>
    from extract_textpoint_slow import *
  File "/nix/store/27s1afr4qypglvkgnidvxs53xz01dv2b-python3.10-paddleocr-2.6.1.0/lib/python3.10/site-packages/paddleocr/ppocr/utils/e2e_utils/extract_textpoint_slow.py", line 24, in <module>
    from skimage.morphology._skeletonize import thin
  File "/nix/store/lwi165qs62nzd8nnv147hbbdxmb7j853-python3.10-scikit-image-0.19.3/lib/python3.10/site-packages/skimage/morphology/__init__.py", line 8, in <module>
    from ..measure._label import label
  File "/nix/store/lwi165qs62nzd8nnv147hbbdxmb7j853-python3.10-scikit-image-0.19.3/lib/python3.10/site-packages/skimage/measure/__init__.py", line 6, in <module>
    from ._polygon import approximate_polygon, subdivide_polygon
  File "/nix/store/lwi165qs62nzd8nnv147hbbdxmb7j853-python3.10-scikit-image-0.19.3/lib/python3.10/site-packages/skimage/measure/_polygon.py", line 2, in <module>
    from scipy import signal
  File "/nix/store/w31znvp46j9mgmvyh781ajk6fgi13i4f-python3.10-scipy-1.11.1/lib/python3.10/site-packages/scipy/__init__.py", line 189, in __getattr__
    return _importlib.import_module(f'scipy.{name}')
  File "/nix/store/2c7sgx69p6mmp76cvmi5j6c72dj76jj8-python3-3.10.12/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "/nix/store/w31znvp46j9mgmvyh781ajk6fgi13i4f-python3.10-scipy-1.11.1/lib/python3.10/site-packages/scipy/signal/__init__.py", line 311, in <module>
    from . import _sigtools, windows
  File "/nix/store/w31znvp46j9mgmvyh781ajk6fgi13i4f-python3.10-scipy-1.11.1/lib/python3.10/site-packages/scipy/signal/windows/__init__.py", line 42, in <module>
    from ._windows import *
  File "/nix/store/w31znvp46j9mgmvyh781ajk6fgi13i4f-python3.10-scipy-1.11.1/lib/python3.10/site-packages/scipy/signal/windows/_windows.py", line 7, in <module>
    from scipy import linalg, special, fft as sp_fft
  File "/nix/store/w31znvp46j9mgmvyh781ajk6fgi13i4f-python3.10-scipy-1.11.1/lib/python3.10/site-packages/scipy/__init__.py", line 189, in __getattr__
    return _importlib.import_module(f'scipy.{name}')
  File "/nix/store/2c7sgx69p6mmp76cvmi5j6c72dj76jj8-python3-3.10.12/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "/nix/store/w31znvp46j9mgmvyh781ajk6fgi13i4f-python3.10-scipy-1.11.1/lib/python3.10/site-packages/scipy/fft/__init__.py", line 92, in <module>
    from ._helper import next_fast_len
  File "/nix/store/w31znvp46j9mgmvyh781ajk6fgi13i4f-python3.10-scipy-1.11.1/lib/python3.10/site-packages/scipy/fft/_helper.py", line 3, in <module>
    from ._pocketfft import helper as _helper
  File "/nix/store/w31znvp46j9mgmvyh781ajk6fgi13i4f-python3.10-scipy-1.11.1/lib/python3.10/site-packages/scipy/fft/_pocketfft/__init__.py", line 3, in <module>
    from .basic import *
  File "/nix/store/w31znvp46j9mgmvyh781ajk6fgi13i4f-python3.10-scipy-1.11.1/lib/python3.10/site-packages/scipy/fft/_pocketfft/basic.py", line 6, in <module>
    from . import pypocketfft as pfft
ImportError: /nix/store/f9jd8l1414d5yxs7p00gr0a6yz4qirf0-gcc-11.4.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/w31znvp46j9mgmvyh781ajk6fgi13i4f-python3.10-scipy-1.11.1/lib/python3.10/site-packages/scipy/fft/_pocketfft/pypocketfft.cpython-310-x86_64-linux-gnu.so)
```
----

I don't really know what to do about this, and personally, I won't have time to continue working on this after today. I'm hoping @happysalada can take it from here, or someone who inherits the project I wanted to use this for at work will take over.
