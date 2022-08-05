From: "larsr" <larsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torpy: init at 1.1.6
Date: Fri, 05 Aug 2022 08:07:28 +0000
Message-ID: <180229.rc938559162@nixpkgs.nixlore.dev>
In-Reply-To: <180229.rc928886752@nixpkgs.nixlore.dev>
References: <180229@nixpkgs.nixlore.dev> <180229.rc928886752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180229#discussion_r938559162
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torpy/default.nix b/pkgs/development/python-modules/torpy/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    cryptography
> +    requests
> +   ];
> +
> +  checkInputs = [
> +    pytest

This makes the tests fail with `OSError: [Errno 101] Network is unreachable`

```
tests/integration/test_integration.py::test_clearnet_raw
-------------------------------- live log call ---------------------------------
[08:04:28] [MainThread      ] Loaded 10 authorities dir
[08:04:28] [MainThread      ] Loaded 141 fallbacks dir
[08:04:28] [MainThread      ] Downloading new consensus...
[08:04:28] [MainThread      ] There is no internal dir circuit yet. Creating it...
[08:04:28] [MainThread      ] There is no reasonable live consensus... use fallback dirs
[08:04:28] [MainThread      ] Connecting to guard node 5.189.169.190:8080... (Internal dir client)
[08:04:28] [MainThread      ] Connecting socket to 5.189.169.190:8080 relay...
[08:04:28] [MainThread      ] [Errno 101] Network is unreachable
[08:04:28] [MainThread      ] [ignored]
Traceback (most recent call last):
  File "/build/source/torpy/cell_socket.py", line 63, in connect
    self._socket.connect((self._router.ip, self._router.or_port))
  File "/nix/store/6v602p5l3c05iiq7jx8y0rjwiv2n8hhj-python3-3.9.13/lib/python3.9/ssl.py", line 1343, in connect
    self._real_connect(addr, False)
  File "/nix/store/6v602p5l3c05iiq7jx8y0rjwiv2n8hhj-python3-3.9.13/lib/python3.9/ssl.py", line 1330, in _real_connect
    super().connect(addr)
OSError: [Errno 101] Network is unreachable
```
