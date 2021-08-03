From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.deemix: init at 3.4.1
Date: Tue, 03 Aug 2021 19:57:13 +0000
Message-ID: <132580.rc682059617@nixpkgs.nixlore.dev>
In-Reply-To: <132580.patch.d1ea8a1377e2@nixpkgs.nixlore.dev>
References: <132580@nixpkgs.nixlore.dev> <132580.patch.d1ea8a1377e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132580#discussion_r682059617
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deezer-py/default.nix b/pkgs/development/python-modules/deezer-py/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildPythonPackage, fetchPypi, requests }:
> +
> +buildPythonPackage rec {
> +  pname = "deezer-py";
> +  version = "1.1.1";

Only support for [Python > 3.6](https://gitlab.com/RemixDev/deezer-py/-/blob/main/setup.py#L25) present.

```suggestion
  version = "1.1.1";
  disabled = pythonOlder "3.6";
```
