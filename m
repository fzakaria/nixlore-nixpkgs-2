From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monai: init at 0.9.0
Date: Fri, 22 Jul 2022 05:11:56 +0000
Message-ID: <182263.c1192189205@nixpkgs.nixlore.dev>
In-Reply-To: <182263@nixpkgs.nixlore.dev>
References: <182263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182263#issuecomment-1192189205
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Import fails in the `nixpkgs-review` shell for Python 3.10:
```
Python 3.10.5 (main, Jul 14 2022, 15:49:56) [Clang 11.1.0 ] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> import monai
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/kfznbn0iifx5f4pfydmnqgvydikjkckp-python3.9-monai-0.9.0/lib/python3.9/site-packages/monai/__init__.py", line 38, in <module>
    from .utils.module import load_submodules  # noqa: E402
  File "/nix/store/kfznbn0iifx5f4pfydmnqgvydikjkckp-python3.9-monai-0.9.0/lib/python3.9/site-packages/monai/utils/__init__.py", line 15, in <module>
    from .deprecate_utils import DeprecatedError, deprecated, deprecated_arg
  File "/nix/store/kfznbn0iifx5f4pfydmnqgvydikjkckp-python3.9-monai-0.9.0/lib/python3.9/site-packages/monai/utils/deprecate_utils.py", line 19, in <module>
    from monai.utils.module import version_leq
  File "/nix/store/kfznbn0iifx5f4pfydmnqgvydikjkckp-python3.9-monai-0.9.0/lib/python3.9/site-packages/monai/utils/module.py", line 26, in <module>
    import torch
  File "/nix/store/f0mgn9j01yxhfh7smkypyfayg7hqd89v-python3.9-pytorch-1.11.0/lib/python3.9/site-packages/torch/__init__.py", line 216, in <module>
    raise ImportError(textwrap.dedent('''
ImportError: Failed to load PyTorch C extensions:
    It appears that PyTorch has loaded the `torch/_C` folder
    of the PyTorch repository rather than the C extensions which
    are expected in the `torch._C` namespace. This can occur when
    using the `install` workflow. e.g.
        $ python setup.py install && python -c "import torch"

    This error can generally be solved using the `develop` workflow
        $ python setup.py develop && python -c "import torch"  # This should succeed
    or by running Python from a different directory.
```
But it works with Python 3.9 (and it builds with both versions)
