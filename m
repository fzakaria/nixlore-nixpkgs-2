From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.altair: 4.2.2 -> 5.0.1
Date: Tue, 18 Jul 2023 12:52:45 +0000
Message-ID: <237915.c1640157890@nixpkgs.nixlore.dev>
In-Reply-To: <237915@nixpkgs.nixlore.dev>
References: <237915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237915#issuecomment-1640157890
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
./results/streamlit/bin/streamlit 
Traceback (most recent call last):
  File "/nix/store/wcgsxyflkp22zllhpprsc0m2zmxyb1ph-python3.11-numpy-1.24.2/lib/python3.11/site-packages/numpy/core/__init__.py", line 23, in <module>
    from . import multiarray
  File "/nix/store/wcgsxyflkp22zllhpprsc0m2zmxyb1ph-python3.11-numpy-1.24.2/lib/python3.11/site-packages/numpy/core/multiarray.py", line 10, in <module>
    from . import overrides
  File "/nix/store/wcgsxyflkp22zllhpprsc0m2zmxyb1ph-python3.11-numpy-1.24.2/lib/python3.11/site-packages/numpy/core/overrides.py", line 6, in <module>
    from numpy.core._multiarray_umath import (
ModuleNotFoundError: No module named 'numpy.core._multiarray_umath'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/b0jjxhfavfpiapjasmw8sx9mdj2507hf-streamlit-1.24.0/bin/.streamlit-wrapped", line 6, in <module>
    from streamlit.web.cli import main
  File "/nix/store/b0jjxhfavfpiapjasmw8sx9mdj2507hf-streamlit-1.24.0/lib/python3.10/site-packages/streamlit/__init__.py", line 55, in <module>
    from streamlit.delta_generator import DeltaGenerator as _DeltaGenerator
  File "/nix/store/b0jjxhfavfpiapjasmw8sx9mdj2507hf-streamlit-1.24.0/lib/python3.10/site-packages/streamlit/delta_generator.py", line 36, in <module>
    from streamlit import config, cursor, env_util, logger, runtime, type_util, util
  File "/nix/store/b0jjxhfavfpiapjasmw8sx9mdj2507hf-streamlit-1.24.0/lib/python3.10/site-packages/streamlit/cursor.py", line 18, in <module>
    from streamlit.runtime.scriptrunner import get_script_run_ctx
  File "/nix/store/b0jjxhfavfpiapjasmw8sx9mdj2507hf-streamlit-1.24.0/lib/python3.10/site-packages/streamlit/runtime/__init__.py", line 16, in <module>
    from streamlit.runtime.runtime import Runtime as Runtime
  File "/nix/store/b0jjxhfavfpiapjasmw8sx9mdj2507hf-streamlit-1.24.0/lib/python3.10/site-packages/streamlit/runtime/runtime.py", line 31, in <module>
    from streamlit.runtime.app_session import AppSession
  File "/nix/store/b0jjxhfavfpiapjasmw8sx9mdj2507hf-streamlit-1.24.0/lib/python3.10/site-packages/streamlit/runtime/app_session.py", line 35, in <module>
    from streamlit.runtime import caching, legacy_caching
  File "/nix/store/b0jjxhfavfpiapjasmw8sx9mdj2507hf-streamlit-1.24.0/lib/python3.10/site-packages/streamlit/runtime/caching/__init__.py", line 21, in <module>
    from streamlit.runtime.caching.cache_data_api import (
  File "/nix/store/b0jjxhfavfpiapjasmw8sx9mdj2507hf-streamlit-1.24.0/lib/python3.10/site-packages/streamlit/runtime/caching/cache_data_api.py", line 32, in <module>
    from streamlit.runtime.caching.cache_errors import CacheError, CacheKeyNotFoundError
  File "/nix/store/b0jjxhfavfpiapjasmw8sx9mdj2507hf-streamlit-1.24.0/lib/python3.10/site-packages/streamlit/runtime/caching/cache_errors.py", line 18, in <module>
    from streamlit import type_util
  File "/nix/store/b0jjxhfavfpiapjasmw8sx9mdj2507hf-streamlit-1.24.0/lib/python3.10/site-packages/streamlit/type_util.py", line 40, in <module>
    import numpy as np
  File "/nix/store/wcgsxyflkp22zllhpprsc0m2zmxyb1ph-python3.11-numpy-1.24.2/lib/python3.11/site-packages/numpy/__init__.py", line 141, in <module>
    from . import core
  File "/nix/store/wcgsxyflkp22zllhpprsc0m2zmxyb1ph-python3.11-numpy-1.24.2/lib/python3.11/site-packages/numpy/core/__init__.py", line 49, in <module>
    raise ImportError(msg)
ImportError: 

IMPORTANT: PLEASE READ THIS FOR ADVICE ON HOW TO SOLVE THIS ISSUE!

Importing the numpy C-extensions failed. This error can happen for
many reasons, often due to issues with your setup or how NumPy was
installed.

We have compiled some common reasons and troubleshooting tips at:

    https://numpy.org/devdocs/user/troubleshooting-importerror.html

Please note and check the following:

  * The Python version is: Python3.10 from "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/bin/python3.10"
  * The NumPy version is: "1.24.2"

and make sure that they are the versions you expect.
Please carefully study the documentation linked above for further help.

Original error was: No module named 'numpy.core._multiarray_umath'
```
streamlit has some errors with numpy after updating, they seem to be related becuase they don't happen on master or when reseting the commit.
