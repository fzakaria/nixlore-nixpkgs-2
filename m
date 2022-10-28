From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hydrus-api: init at 4.0.0
Date: Fri, 28 Oct 2022 07:40:08 +0000
Message-ID: <198187.rc1007752188@nixpkgs.nixlore.dev>
In-Reply-To: <198187.patch.77dec2d67b20@nixpkgs.nixlore.dev>
References: <198187@nixpkgs.nixlore.dev> <198187.patch.77dec2d67b20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198187#discussion_r1007752188
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hydrus-api/default.nix b/pkgs/development/python-modules/hydrus-api/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +, requests
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "hydrus-api";
> +  version = "4.0.0";

Upstream says [`Python >= 3.9`](https://gitlab.com/cryzed/hydrus-api/-/blob/master/README.md#requirements).

```suggestion
  version = "4.0.0";
  format = "setuptools";

  disabled = pythonOlder "3.9";
```
