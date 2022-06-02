From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.datadiff: 1.1.6 -> 2.0.0
Date: Thu, 02 Jun 2022 16:04:32 +0000
Message-ID: <174018.rc888133855@nixpkgs.nixlore.dev>
In-Reply-To: <174018.rc878914524@nixpkgs.nixlore.dev>
References: <174018@nixpkgs.nixlore.dev> <174018.rc878914524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174018#discussion_r888133855
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datadiff/default.nix b/pkgs/development/python-modules/datadiff/default.nix
> @@ -2,24 +2,35 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "datadiff";
> -  version = "1.1.6";
> +  version = "2.0.0";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.7";

Such a fact should be made visible through e.g. the `python36` package, it is not related to `datadiff`.
I always set to whatever upstream claims it supports.
