From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Sat, 13 Mar 2021 12:49:29 +0000
Message-ID: <98734.c798319674@nixpkgs.nixlore.dev>
In-Reply-To: <98734@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#issuecomment-798319674
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not OK right?
```
(ins)[nix-shell:~/.cache/nixpkgs-review/pr-98734]$ ./results/zerobin/bin/zerobin --help
Traceback (most recent call last):
  File "/nix/store/44745hzps8f24gch6jx461kilbwk5jc6-zerobin-1.0.5/bin/.zerobin-wrapped", line 6, in <module>
    from zerobin.cli import main
  File "/nix/store/44745hzps8f24gch6jx461kilbwk5jc6-zerobin-1.0.5/lib/python3.8/site-packages/zerobin/cli.py", line 22, in <module>
    from zerobin.routes import get_app
  File "/nix/store/44745hzps8f24gch6jx461kilbwk5jc6-zerobin-1.0.5/lib/python3.8/site-packages/zerobin/routes.py", line 23, in <module>
    from beaker.middleware import SessionMiddleware
  File "/nix/store/jrcqj6iap1565drvcr0b8b3r2fpczfz5-python3.9-Beaker-1.11.0/lib/python3.9/site-packages/beaker/middleware.py", line 11, in <module>
    from beaker.cache import CacheManager
  File "/nix/store/jrcqj6iap1565drvcr0b8b3r2fpczfz5-python3.9-Beaker-1.11.0/lib/python3.9/site-packages/beaker/cache.py", line 15, in <module>
    from beaker.crypto.util import sha1
  File "/nix/store/jrcqj6iap1565drvcr0b8b3r2fpczfz5-python3.9-Beaker-1.11.0/lib/python3.9/site-packages/beaker/crypto/__init__.py", line 5, in <module>
    from beaker.crypto.util import hmac, sha1, hmac_sha1, md5
  File "/nix/store/jrcqj6iap1565drvcr0b8b3r2fpczfz5-python3.9-Beaker-1.11.0/lib/python3.9/site-packages/beaker/crypto/util.py", line 5, in <module>
    from Crypto.Hash import HMAC as hmac, SHA as hmac_sha1
  File "/nix/store/igpkzdypdjfzzj8iz960pcgik51b6mms-python3.9-pycryptodome-3.9.9/lib/python3.9/site-packages/Crypto/Hash/HMAC.py", line 38, in <module>
    from Crypto.Hash import MD5
  File "/nix/store/igpkzdypdjfzzj8iz960pcgik51b6mms-python3.9-pycryptodome-3.9.9/lib/python3.9/site-packages/Crypto/Hash/MD5.py", line 29, in <module>
    _raw_md5_lib = load_pycryptodome_raw_lib("Crypto.Hash._MD5",
  File "/nix/store/igpkzdypdjfzzj8iz960pcgik51b6mms-python3.9-pycryptodome-3.9.9/lib/python3.9/site-packages/Crypto/Util/_raw_api.py", line 308, in load_pycryptodome_raw_lib
    raise OSError("Cannot load native module '%s': %s" % (name, ", ".join(attempts)))
OSError: Cannot load native module 'Crypto.Hash._MD5': Trying '_MD5.cpython-38-x86_64-linux-gnu.so': cannot load library '/nix/store/igpkzdypdjfzzj8iz960pcgik51b6mms-python3.9-pycryptodome-3.9.9/lib/python3.9/site-packages/Crypto/Util/../Hash/_MD5.cpython-38-x86_64-linux-gnu.so': /nix/store/igpkzdypdjfzzj8iz960pcgik51b6mms-python3.9-pycryptodome-3.9.9/lib/python3.9/site-packages/Crypto/Util/../Hash/_MD5.cpython-38-x86_64-linux-gnu.so: cannot open shared object file: No such file or directory.  Additionally, ctypes.util.find_library() did not manage to locate a library called '/nix/store/igpkzdypdjfzzj8iz960pcgik51b6mms-python3.9-pycryptodome-3.9.9/lib/python3.9/site-packages/Crypto/Util/../Hash/_MD5.cpython-38-x86_64-linux-gnu.so', Trying '_MD5.abi3.so': cannot load library '/nix/store/igpkzdypdjfzzj8iz960pcgik51b6mms-python3.9-pycryptodome-3.9.9/lib/python3.9/site-packages/Crypto/Util/../Hash/_MD5.abi3.so': /nix/store/igpkzdypdjfzzj8iz960pcgik51b6mms-python3.9-pycryptodome-3.9.9/lib/python3.9/site-packages/Crypto/Util/../Hash/_MD5.abi3.so: cannot open shared object file: No such file or directory.  Additionally, ctypes.util.find_library() did not manage to locate a library called '/nix/store/igpkzdypdjfzzj8iz960pcgik51b6mms-python3.9-pycryptodome-3.9.9/lib/python3.9/site-packages/Crypto/Util/../Hash/_MD5.abi3.so', Trying '_MD5.so': cannot load library '/nix/store/igpkzdypdjfzzj8iz960pcgik51b6mms-python3.9-pycryptodome-3.9.9/lib/python3.9/site-packages/Crypto/Util/../Hash/_MD5.so': /nix/store/igpkzdypdjfzzj8iz960pcgik51b6mms-python3.9-pycryptodome-3.9.9/lib/python3.9/site-packages/Crypto/Util/../Hash/_MD5.so: cannot open shared object file: No such file or directory.  Additionally, ctypes.util.find_library() did not manage to locate a library called '/nix/store/igpkzdypdjfzzj8iz960pcgik51b6mms-python3.9-pycryptodome-3.9.9/lib/python3.9/site-packages/Crypto/Util/../Hash/_MD5.so'

```
