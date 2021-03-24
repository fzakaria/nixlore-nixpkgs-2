From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pyxnat: unbreak
Date: Wed, 24 Mar 2021 23:57:24 +0000
Message-ID: <117524.rc600950603@nixpkgs.nixlore.dev>
In-Reply-To: <117524.rc600921219@nixpkgs.nixlore.dev>
References: <117524@nixpkgs.nixlore.dev> <117524.rc600921219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117524#discussion_r600950603
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxnat/default.nix b/pkgs/development/python-modules/pyxnat/default.nix
> @@ -10,7 +10,7 @@
>  buildPythonPackage rec {
>    pname = "pyxnat";
>    version = "1.4";
> -  disabled = isPy27;
> +  disabled = ! (pythonAtLeast "3.7");

We still have `python36` but I guess most packages are not tested on it.
