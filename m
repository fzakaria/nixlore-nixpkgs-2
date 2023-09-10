From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.vg: init at 2.0.0
Date: Sun, 10 Sep 2023 17:01:32 +0000
Message-ID: <254437.rc1320822455@nixpkgs.nixlore.dev>
In-Reply-To: <254437.patch.9da9228f98c6@nixpkgs.nixlore.dev>
References: <254437@nixpkgs.nixlore.dev> <254437.patch.9da9228f98c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254437#discussion_r1320822455
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vg/default.nix b/pkgs/development/python-modules/vg/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, poetry-core
> +, setuptools
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "vg";
> +  version = "2.0.0";
> +  format = "pyproject";

```suggestion
  format = "pyproject";
  disabled = pythonOlder "3.7";
```
It requires a newer Python than 3.6, so it would be good if we disable everything below 3.7 here.
