From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysrs: init at 1.0.3
Date: Wed, 04 Jan 2023 09:29:57 +0000
Message-ID: <208610.rc1061286901@nixpkgs.nixlore.dev>
In-Reply-To: <208610.patch.02071645ac9f@nixpkgs.nixlore.dev>
References: <208610@nixpkgs.nixlore.dev> <208610.patch.02071645ac9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208610#discussion_r1061286901
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysrs/default.nix b/pkgs/development/python-modules/pysrs/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +, bsddb3
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pysrs";
> +  version = "1.0.3";

Latest release [1.0.4](https://github.com/sdgathman/pysrs/releases).

Skip support for older Python release as there is a high chance that nobody will test/use it there.

```suggestion
  version = "1.0.3";
  format = "setuptools";

  disabled = pythonOlder "3.7";
```
