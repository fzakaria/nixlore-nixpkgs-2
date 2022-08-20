From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyisbn: init at 1.3.1
Date: Sat, 20 Aug 2022 11:41:27 +0000
Message-ID: <187566.rc950686143@nixpkgs.nixlore.dev>
In-Reply-To: <187566.patch.ec62674cb06b@nixpkgs.nixlore.dev>
References: <187566@nixpkgs.nixlore.dev> <187566.patch.ec62674cb06b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187566#discussion_r950686143
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyisbn/default.nix b/pkgs/development/python-modules/pyisbn/default.nix
> @@ -0,0 +1,22 @@
> +{ buildPythonPackage, fetchPypi, hypothesis, lib, pytest, pytest-randomly
> +, pytest-cov }:
> +
> +buildPythonPackage rec {
> +  pname = "pyisbn";
> +  version = "1.3.1";
> +

Only [>=3.6](https://github.com/JNRowe/pyisbn/blob/main/setup.cfg#L62) is supported.

```suggestion
  version = "1.3.1";
  format = "setuptools";

  disabled = pythonOlder "3.7";
```
