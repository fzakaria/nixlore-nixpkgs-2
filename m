From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper: 2022.09-23 -> 2022.09-30
Date: Fri, 30 Sep 2022 13:47:44 +0000
Message-ID: <193707.c1263599718@nixpkgs.nixlore.dev>
In-Reply-To: <193707@nixpkgs.nixlore.dev>
References: <193707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193707#issuecomment-1263599718
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version in nixpkgs doesn't have this issue, but I can't run this new version.
```
[nix-shell:~/.cache/nixpkgs-review/pr-193707]$ whisper 
Traceback (most recent call last):
  File "/nix/store/p7rkmymg8k1agznnsx7j84pmcgrjqf1c-python3.10-whisper-unstable-2022-09-30/bin/.whisper-wrapped", line 6, in <module>
    from whisper.transcribe import cli
  File "/nix/store/9mlwjdipzdwqafd2m0qj7m84i84x59q1-python3.9-whisper-unstable-2022-09-30/lib/python3.9/site-packages/whisper/__init__.py", line 8, in <module>
    import torch
  File "/nix/store/mh8gs1vp7rhi4fd31r2mil8dzfhljlgy-python3.9-torch-1.12.1/lib/python3.9/site-packages/torch/__init__.py", line 219, in <module>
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
