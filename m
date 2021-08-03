From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.deemix: init at 3.4.1
Date: Tue, 03 Aug 2021 19:56:40 +0000
Message-ID: <132580.rc682059278@nixpkgs.nixlore.dev>
In-Reply-To: <132580.patch.09f0d12e73d4@nixpkgs.nixlore.dev>
References: <132580@nixpkgs.nixlore.dev> <132580.patch.09f0d12e73d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132580#discussion_r682059278
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deemix/default.nix b/pkgs/development/python-modules/deemix/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, pycryptodomex
> +, mutagen
> +, requests
> +, deezer-py
> +}:
> +buildPythonPackage rec {
> +  pname = "deemix";
> +  version = "3.4.1";

Only support for [Python > 3.7](https://git.freezer.life/RemixDev/deemix-py/src/branch/main/setup.py#L23) present.

```suggestion
  version = "3.4.1";
  disabled = pythonOlder "3.7";
```
