From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydmd: fixed missing dependency
Date: Thu, 18 Aug 2022 15:26:55 +0000
Message-ID: <187290.rc949294271@nixpkgs.nixlore.dev>
In-Reply-To: <187290.patch.fe4c35b4c2f2@nixpkgs.nixlore.dev>
References: <187290@nixpkgs.nixlore.dev> <187290.patch.fe4c35b4c2f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187290#discussion_r949294271
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ezyrb/default.nix b/pkgs/development/python-modules/ezyrb/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ezyrb";
> +  version = "1.3.0";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.6";

All Python releases  below 3.7 are EOL. The chance is very high that nobody will check if the packages work on Python < 3.7
```suggestion
  disabled = pythonOlder "3.7";
```
