From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper: init at unstable-2022-09-21
Date: Thu, 22 Sep 2022 11:56:31 +0000
Message-ID: <192391.r1116907585@nixpkgs.nixlore.dev>
In-Reply-To: <192391@nixpkgs.nixlore.dev>
References: <192391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192391#pullrequestreview-1116907585
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting this error when running the `openai-whisper` package (the bin in the other result works fine).
```fish
𝝺 ./results/openai-whisper/bin/whisper
Traceback (most recent call last):
  File "/nix/store/c1fkpcpz17mccwk9q586a6y2smlwzsbd-python3.10-whisper-unstable-2022-09-21/bin/.whisper-wrapped", line 6, in <module>
    from whisper.transcribe import cli
  File "/nix/store/lv9cxmbxjmma4advdl6h4ihjppvfymg5-python3.9-whisper-unstable-2022-09-21/lib/python3.9/site-packages/whisper/__init__.py", line 8, in <module>
    import torch
  File "/nix/store/ykam416nsgkwymyrmxy366gr5drlkmyf-python3.9-torch-1.12.1/lib/python3.9/site-packages/torch/__init__.py", line 219, in <module>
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
