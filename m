From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Fri, 04 Mar 2022 11:15:38 +0000
Message-ID: <162538.rc819483643@nixpkgs.nixlore.dev>
In-Reply-To: <162538.rc819482721@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev> <162538.rc819482721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#discussion_r819483643
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybluez/default.nix b/pkgs/development/python-modules/pybluez/default.nix
> @@ -2,11 +2,14 @@
> [...]
> +, isPy3k
>  }:
>  
>  buildPythonPackage rec {
>    version = "unstable-20160819";
>    pname = "pybluez";
> +  # requires use2to3, which is no longer supported in setuptools>58
> +  disabled = isPy3k;

How so? I can still (try and) build `python2Packages.pybluez`. These update runs shouldn't be held back by the need to neatly tie these knots. It's enough if users and maintainers notice their software stopped working to start investigating.
