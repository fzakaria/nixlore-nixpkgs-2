From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-irc 0.26.1 -> 0.30.0
Date: Tue, 07 Sep 2021 22:56:30 +0000
Message-ID: <137035.c914678732@nixpkgs.nixlore.dev>
In-Reply-To: <137035@nixpkgs.nixlore.dev>
References: <137035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137035#issuecomment-914678732
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```diff
> nixos/tests/matrix-appservice-irc.nix
> ```
Thanks. I overlooked the test.
After fixing the import, still erroring out with:
```
client # Traceback (most recent call last):
client #   File "/run/current-system/sw/bin/do_test", line 7, in <module>
client #     matrix.register_with_password(username="alice", password="foobar")
client #   File "/nix/store/630jdrv3dxh67gvzd3ca9xmc2cn7an4w-python3-3.9.6-env/lib/python3.9/site-packages/matrix_client/client.py", line 203, in register_with_password
client #     response = self.api.register(
client #   File "/nix/store/630jdrv3dxh67gvzd3ca9xmc2cn7an4w-python3-3.9.6-env/lib/python3.9/site-packages/matrix_client/api.py", line 160, in register
client #     return self._send(
client #   File "/nix/store/630jdrv3dxh67gvzd3ca9xmc2cn7an4w-python3-3.9.6-env/lib/python3.9/site-packages/matrix_client/api.py", line 748, in _send
client #     raise MatrixRequestError(
client # matrix_client.errors.MatrixRequestError: 400: {"errcode":"M_UNKNOWN","error":"An access token should not be provided on requests to /register (except if type is m.login.application_service)"}
```
For me it looks like a bug in the matrix_client python package.
Our code is very simple and we do definitely not pass any access token:
```python
import socket
from matrix_client.client import MatrixClient
from time import sleep

matrix = MatrixClient("${homeserverUrl}")
matrix.register_with_password(username="alice", password="foobar")  // <-- it fails here
...
```
