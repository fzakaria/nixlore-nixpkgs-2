From: "enolan" <enolan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2020.11.01.1 -> 2020.11.12
Date: Sun, 15 Nov 2020 08:22:07 +0000
Message-ID: <103720.c727533451@nixpkgs.nixlore.dev>
In-Reply-To: <103720@nixpkgs.nixlore.dev>
References: <103720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103720#issuecomment-727533451
X-GitHub-Login: enolan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It failed to start when I built it with `nix-review` :( :
```
[nix-shell:~/.cache/nixpkgs-review/pr-103720]$ youtube-dl 
Traceback (most recent call last):
  File "/nix/store/z2pcxb2dk4ijj84csbsbdf8i64nh450p-python3.8-youtube-dl-2020.11.12/bin/.youtube-dl-wrapped", line 6, in <module>
    from youtube_dl import main
  File "/nix/store/z7m0kmb43kl6pacw5mmwgbc2qnqhvr8h-python3.7-youtube-dl-2020.11.12/lib/python3.7/site-packages/youtube_dl/__init__.py", line 15, in <module>
    from .options import (
  File "/nix/store/z7m0kmb43kl6pacw5mmwgbc2qnqhvr8h-python3.7-youtube-dl-2020.11.12/lib/python3.7/site-packages/youtube_dl/options.py", line 8, in <module>
    from .downloader.external import list_external_downloaders
  File "/nix/store/z7m0kmb43kl6pacw5mmwgbc2qnqhvr8h-python3.7-youtube-dl-2020.11.12/lib/python3.7/site-packages/youtube_dl/downloader/__init__.py", line 5, in <module>
    from .hls import HlsFD
  File "/nix/store/z7m0kmb43kl6pacw5mmwgbc2qnqhvr8h-python3.7-youtube-dl-2020.11.12/lib/python3.7/site-packages/youtube_dl/downloader/hls.py", line 6, in <module>
    from Crypto.Cipher import AES
  File "/nix/store/724p4lrxql3zn26b4083k1c7n32hx4g3-python3.7-pycryptodome-3.9.8/lib/python3.7/site-packages/Crypto/Cipher/__init__.py", line 27, in <module>
    from Crypto.Cipher._mode_ecb import _create_ecb_cipher
  File "/nix/store/724p4lrxql3zn26b4083k1c7n32hx4g3-python3.7-pycryptodome-3.9.8/lib/python3.7/site-packages/Crypto/Cipher/_mode_ecb.py", line 35, in <module>
    raw_ecb_lib = load_pycryptodome_raw_lib("Crypto.Cipher._raw_ecb", """
  File "/nix/store/724p4lrxql3zn26b4083k1c7n32hx4g3-python3.7-pycryptodome-3.9.8/lib/python3.7/site-packages/Crypto/Util/_raw_api.py", line 308, in load_pycryptodome_raw_lib
    raise OSError("Cannot load native module '%s': %s" % (name, ", ".join(attempts)))
OSError: Cannot load native module 'Crypto.Cipher._raw_ecb': Trying '_raw_ecb.cpython-38-x86_64-linux-gnu.so': /nix/store/724p4lrxql3zn26b4083k1c7n32hx4g3-python3.7-pycryptodome-3.9.8/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.cpython-38-x86_64-linux-gnu.so: cannot open shared object file: No such file or directory, Trying '_raw_ecb.abi3.so': /nix/store/724p4lrxql3zn26b4083k1c7n32hx4g3-python3.7-pycryptodome-3.9.8/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.abi3.so: cannot open shared object file: No such file or directory, Trying '_raw_ecb.so': /nix/store/724p4lrxql3zn26b4083k1c7n32hx4g3-python3.7-pycryptodome-3.9.8/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.so: cannot open shared object file: No such file or directory
```
