From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2020-09-20 -> 2020.11.01.1
Date: Sun, 01 Nov 2020 17:51:47 +0000
Message-ID: <102366.c720126044@nixpkgs.nixlore.dev>
In-Reply-To: <102366@nixpkgs.nixlore.dev>
References: <102366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102366#issuecomment-720126044
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A test download fails like this, for me:
```
[nix-shell:~/.cache/nixpkgs-review/pr-102366]$ ./results/youtube-dl/bin/youtube-dl 'https://www.youtube.com/watch?v=UxxajLWwzqY'
Traceback (most recent call last):
  File "/nix/store/nr6lqsqaddwd6hkajzkf1c8sgi6nkqqz-python3.8-youtube-dl-2020.11.01.1/bin/.youtube-dl-wrapped", line 6, in <module>
    from youtube_dl import main
  File "/nix/store/0015hbvkw7srn735vgd6f0khafna8yrl-python3.7-youtube-dl-2020.11.01.1/lib/python3.7/site-packages/youtube_dl/__init__.py", line 15, in <module>
    from .options import (
  File "/nix/store/0015hbvkw7srn735vgd6f0khafna8yrl-python3.7-youtube-dl-2020.11.01.1/lib/python3.7/site-packages/youtube_dl/options.py", line 8, in <module>
    from .downloader.external import list_external_downloaders
  File "/nix/store/0015hbvkw7srn735vgd6f0khafna8yrl-python3.7-youtube-dl-2020.11.01.1/lib/python3.7/site-packages/youtube_dl/downloader/__init__.py", line 5, in <module>
    from .hls import HlsFD
  File "/nix/store/0015hbvkw7srn735vgd6f0khafna8yrl-python3.7-youtube-dl-2020.11.01.1/lib/python3.7/site-packages/youtube_dl/downloader/hls.py", line 6, in <module>
    from Crypto.Cipher import AES
  File "/nix/store/fvj3xigmi9f2pizdigyd86y4wq0phfak-python3.7-pycryptodome-3.9.8/lib/python3.7/site-packages/Crypto/Cipher/__init__.py", line 27, in <module>
    from Crypto.Cipher._mode_ecb import _create_ecb_cipher
  File "/nix/store/fvj3xigmi9f2pizdigyd86y4wq0phfak-python3.7-pycryptodome-3.9.8/lib/python3.7/site-packages/Crypto/Cipher/_mode_ecb.py", line 35, in <module>
    raw_ecb_lib = load_pycryptodome_raw_lib("Crypto.Cipher._raw_ecb", """
  File "/nix/store/fvj3xigmi9f2pizdigyd86y4wq0phfak-python3.7-pycryptodome-3.9.8/lib/python3.7/site-packages/Crypto/Util/_raw_api.py", line 308, in load_pycryptodome_raw_lib
    raise OSError("Cannot load native module '%s': %s" % (name, ", ".join(attempts)))
OSError: Cannot load native module 'Crypto.Cipher._raw_ecb': Trying '_raw_ecb.cpython-38-x86_64-linux-gnu.so': /nix/store/fvj3xigmi9f2pizdigyd86y4wq0phfak-python3.7-pycryptodome-3.9.8/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.cpython-38-x86_64-linux-gnu.so: cannot open shared object file: No such file or directory, Trying '_raw_ecb.abi3.so': /nix/store/fvj3xigmi9f2pizdigyd86y4wq0phfak-python3.7-pycryptodome-3.9.8/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.abi3.so: cannot open shared object file: No such file or directory, Trying '_raw_ecb.so': /nix/store/fvj3xigmi9f2pizdigyd86y4wq0phfak-python3.7-pycryptodome-3.9.8/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.so: cannot open shared object file: No such file or directory
```
Edit: Apparently that's only the case in a `nixpkgs-review` shell, where `PYTHONPATH` is set to something that breaks this somehow, so disregard this.
