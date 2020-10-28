From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: 0.116.4 -> 0.117.0 (+ additional package updates)
Date: Wed, 28 Oct 2020 20:57:38 +0000
Message-ID: <101968.rc513755299@nixpkgs.nixlore.dev>
In-Reply-To: <101968.patch.3ffe96e7f8ae@nixpkgs.nixlore.dev>
References: <101968@nixpkgs.nixlore.dev> <101968.patch.3ffe96e7f8ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101968#discussion_r513755299
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpx/default.nix b/pkgs/development/python-modules/httpx/default.nix
> @@ -1,71 +1,61 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "httpx";
> -  version = "0.14.2";
> -  disabled = isPy27;
> +  version = "0.16.1";
> +  disabled = pythonOlder "3.6";

looks like a regression:
```
builder for '/nix/store/667gj5w9jcysm7pad0b4lma5hv4zkggf-python3.7-asgi-csrf-0.7.drv' failed with exit code 2; last 10 log lines:
  ImportError while importing test module '/build/source/test_asgi_csrf.py'.
  Hint: make sure your test modules/packages have valid Python names.
  Traceback:
  test_asgi_csrf.py:7: in <module>
      from httpx._content_streams import MultipartStream
  E   ModuleNotFoundError: No module named 'httpx._content_streams'
  =========================== short test summary info ============================
  ERROR test_asgi_csrf.py
  !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
  =============================== 1 error in 0.15s ===============================
cannot build derivation '/nix/store/hda4799m3wcb5mfazk2x1s77i0v8qykr-python3.7-datasette-0.46.drv': 1 dependencies couldn't be built
```
