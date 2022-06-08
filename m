From: "padhia" <padhia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing binutils dependency
Date: Wed, 08 Jun 2022 15:29:19 +0000
Message-ID: <176917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176917
X-GitHub-Login: padhia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`snowflake-connector-python` module fails due to missing `binutils` dependency.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run --impure --expr 'with builtins.getFlake "nixpkgs"; with legacyPackages.${builtins.currentSystem}; python310.withPackages (ps: with ps; [ snowflake-connector-python ])' <<< "from snowflake.connector import connect;connect(account='xyz', user='user', password='secret')"`

### Expected behavior
Either a Snowflake connection object or a Python DB API exception

### Screenshots
```
(... truncated)
  File "/nix/store/wdwr18af8bd84x8c6wsnz5jc37wgjq10-python3-3.10.4-env/lib/python3.10/site-packages/snowflake/connector/ssl_wrap_socket.py", line 78, in ssl_wrap_socket_with_ocsp
    from .ocsp_asn1crypto import SnowflakeOCSPAsn1Crypto as SFOCSP
  File "/nix/store/wdwr18af8bd84x8c6wsnz5jc37wgjq10-python3-3.10.4-env/lib/python3.10/site-packages/snowflake/connector/ocsp_asn1crypto.py", line 61, in <module>
    from oscrypto import asymmetric
  File "/nix/store/wdwr18af8bd84x8c6wsnz5jc37wgjq10-python3-3.10.4-env/lib/python3.10/site-packages/oscrypto/asymmetric.py", line 19, in <module>
    from ._asymmetric import _unwrap_private_key_info
  File "/nix/store/wdwr18af8bd84x8c6wsnz5jc37wgjq10-python3-3.10.4-env/lib/python3.10/site-packages/oscrypto/_asymmetric.py", line 27, in <module>
    from .kdf import pbkdf1, pbkdf2, pkcs12_kdf
  File "/nix/store/wdwr18af8bd84x8c6wsnz5jc37wgjq10-python3-3.10.4-env/lib/python3.10/site-packages/oscrypto/kdf.py", line 9, in <module>
    from .util import rand_bytes
  File "/nix/store/wdwr18af8bd84x8c6wsnz5jc37wgjq10-python3-3.10.4-env/lib/python3.10/site-packages/oscrypto/util.py", line 14, in <module>
    from ._openssl.util import rand_bytes
  File "/nix/store/wdwr18af8bd84x8c6wsnz5jc37wgjq10-python3-3.10.4-env/lib/python3.10/site-packages/oscrypto/_openssl/util.py", line 6, in <module>
    from ._libcrypto import libcrypto, libcrypto_version_info, handle_openssl_error
  File "/nix/store/wdwr18af8bd84x8c6wsnz5jc37wgjq10-python3-3.10.4-env/lib/python3.10/site-packages/oscrypto/_openssl/_libcrypto.py", line 9, in <module>
    from ._libcrypto_cffi import (
  File "/nix/store/wdwr18af8bd84x8c6wsnz5jc37wgjq10-python3-3.10.4-env/lib/python3.10/site-packages/oscrypto/_openssl/_libcrypto_cffi.py", line 27, in <module>
    raise LibraryNotFoundError('The library libcrypto could not be found')
oscrypto.errors.LibraryNotFoundError: The library libcrypto could not be found
```
### Additional context
[This solution](https://github.com/dbt-labs/dbt-core/issues/3366#issuecomment-849764321) fixed the issue (by installing `binutils` package).

I don't have a way to directly test the underlying packages to nail down the root cause, but this issue is likely due to the upstream package [oscrypto](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/oscrypto/default.nix) or even further up at the Python interpreter level (because `ctypes` is a built-in Python module) is missing the `binutils` dependency.

### Notify maintainers

@fabaff @r-ryantm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.11 (Raccoon), 22.11.20220530.f1c1676`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220512_d354fc3`
 - channels(user): `"home-manager"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176917
