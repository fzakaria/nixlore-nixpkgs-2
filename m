From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `weechat-matrix` fails on `nixpkgs-unstable` (Python 3.10)
Date: Wed, 22 Jun 2022 07:25:52 +0000
Message-ID: <178540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178540
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `weechat` plugin `weechat-matrix` fails to load.

### Steps To Reproduce
1. Activate `weechat-matrix` plugin.
2. Start `weechat`.

The following error is thrown:
```
09:08 python: loading script "/nix/store/q6a004zhnf7bixshlik0dhjsf7z5x0fs-python3.10-weechat-matrix-0.3.0/share/matrix.py"
09:08 python: registered script "matrix", version 0.3.0 (matrix chat plugin)
09:08 python: stdout/stderr (matrix): Traceback (most recent call last):
09:08 python: stdout/stderr (matrix):   File "/nix/store/q6a004zhnf7bixshlik0dhjsf7z5x0fs-python3.10-weechat-matrix-0.3.0/share/matrix.py", line 709, in <module>
09:08 python: stdout/stderr (matrix):     create_default_server(G.CONFIG)
09:08 python: stdout/stderr (matrix):   File "/nix/store/q6a004zhnf7bixshlik0dhjsf7z5x0fs-python3.10-weechat-matrix-0.3.0/lib/python3.10/site-packages/matrix/server.py", line 1989, in create_default_server
09:08 python: stdout/stderr (matrix):     server = MatrixServer("matrix_org", config_file._ptr)
09:08 python: stdout/stderr (matrix):   File "/nix/store/q6a004zhnf7bixshlik0dhjsf7z5x0fs-python3.10-weechat-matrix-0.3.0/lib/python3.10/site-packages/matrix/server.py", line 307, in __init__
09:08 python: stdout/stderr (matrix):     self.ssl_context.set_npn_protocols(["h2", "http/1.1"])
09:08 python: stdout/stderr (matrix):   File "/nix/store/6wiycdxh63mk4krdd75db0hshicna6yy-python3-3.10.4/lib/python3.10/ssl.py", line 546, in set_npn_protocols
09:08 python: stdout/stderr (matrix):     self._set_npn_protocols(protos)
09:08 python: stdout/stderr (matrix): AttributeError: 'SSLContext' object has no attribute '_set_npn_protocols'. Did you mean: 'set_npn_protocols'?
09:08 =!= python: unable to parse file "/nix/store/q6a004zhnf7bixshlik0dhjsf7z5x0fs-python3.10-weechat-matrix-0.3.0/share/matrix.py"
```
### Additional context
- Recently, Python was updated to 3.10 on `nixpkgs-unstable`, which I am using.
- I found https://github.com/poljar/weechat-matrix/pull/309.

I think we have to update `weechat-matrix`, but no version has been released since 0.3.0.

### Notify maintainers
@tilpner @emily

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.47, NixOS, 22.11 (Raccoon), 22.11.20220620.c8f6b47`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - nixpkgs: `/nix/store/ib01dby2hqn0c4qr3qx36y3l1lhm44na-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178540
