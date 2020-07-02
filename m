From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantalaimon: 0.6.3 -> 0.6.4; pythonPackages.matrix-nio: 0.12.0 -> 0.14.1
Date: Thu, 02 Jul 2020 19:00:26 +0000
Message-ID: <91968.c653172284@nixpkgs.nixlore.dev>
In-Reply-To: <91968@nixpkgs.nixlore.dev>
References: <91968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91968#issuecomment-653172284
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not work:
```
[nix-shell:~/.cache/nixpkgs-review/pr-91968]$ pantalaimon --version
Traceback (most recent call last):
  File "/nix/store/klnhc6nvfp6g411zrg1mj3krxbq8lbs4-pantalaimon-0.6.4/bin/.pantalaimon-wrapped", line 6, in <module>
    from pantalaimon.main import main
  File "/nix/store/klnhc6nvfp6g411zrg1mj3krxbq8lbs4-pantalaimon-0.6.4/lib/python3.8/site-packages/pantalaimon/main.py", line 24, in <module>
    import nio
  File "/nix/store/9kv6l8xfp4jbn9933gclrhsigvjiq02n-python3.7-matrix-nio-0.14.1/lib/python3.7/site-packages/nio/__init__.py", line 2, in <module>
    from .client import *
  File "/nix/store/9kv6l8xfp4jbn9933gclrhsigvjiq02n-python3.7-matrix-nio-0.14.1/lib/python3.7/site-packages/nio/client/__init__.py", line 3, in <module>
    from .base_client import Client, ClientConfig
  File "/nix/store/9kv6l8xfp4jbn9933gclrhsigvjiq02n-python3.7-matrix-nio-0.14.1/lib/python3.7/site-packages/nio/client/base_client.py", line 35, in <module>
    from ..crypto import ENCRYPTION_ENABLED
  File "/nix/store/9kv6l8xfp4jbn9933gclrhsigvjiq02n-python3.7-matrix-nio-0.14.1/lib/python3.7/site-packages/nio/crypto/__init__.py", line 16, in <module>
    from .attachments import encrypt_attachment, decrypt_attachment
  File "/nix/store/9kv6l8xfp4jbn9933gclrhsigvjiq02n-python3.7-matrix-nio-0.14.1/lib/python3.7/site-packages/nio/crypto/attachments.py", line 25, in <module>
    from Crypto.Cipher import AES
  File "/nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Cipher/__init__.py", line 27, in <module>
    from Crypto.Cipher._mode_ecb import _create_ecb_cipher
  File "/nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Cipher/_mode_ecb.py", line 35, in <module>
    raw_ecb_lib = load_pycryptodome_raw_lib("Crypto.Cipher._raw_ecb", """
  File "/nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Util/_raw_api.py", line 303, in load_pycryptodome_raw_lib
    raise OSError("Cannot load native module '%s': %s" % (name, ", ".join(attempts)))
OSError: Cannot load native module 'Crypto.Cipher._raw_ecb': Trying '_raw_ecb.cpython-38-x86_64-linux-gnu.so': cannot load library '/nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.cpython-38-x86_64-linux-gnu.so': /nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.cpython-38-x86_64-linux-gnu.so: cannot open shared object file: No such file or directory.  Additionally, ctypes.util.find_library() did not manage to locate a library called '/nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.cpython-38-x86_64-linux-gnu.so', Trying '_raw_ecb.abi3.so': cannot load library '/nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.abi3.so': /nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.abi3.so: cannot open shared object file: No such file or directory.  Additionally, ctypes.util.find_library() did not manage to locate a library called '/nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.abi3.so', Trying '_raw_ecb.so': cannot load library '/nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.so': /nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.so: cannot open shared object file: No such file or directory.  Additionally, ctypes.util.find_library() did not manage to locate a library called '/nix/store/5i9l7ys3ci47ln52pkmc1p15p20bni87-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages/Crypto/Util/../Cipher/_raw_ecb.so'
```
