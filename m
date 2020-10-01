From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.debugpy: 1.0.0b12 -> 1.0.0
Date: Thu, 01 Oct 2020 04:50:53 +0000
Message-ID: <99213.rc497982180@nixpkgs.nixlore.dev>
In-Reply-To: <99213.rc497976702@nixpkgs.nixlore.dev>
References: <99213@nixpkgs.nixlore.dev> <99213.rc497976702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99213#discussion_r497982180
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
> @@ -49,14 +59,23 @@ buildPythonPackage rec {
> [...]
>  
>    # Override default arguments in pytest.ini
>    checkPhase = "pytest --timeout 0 -n $NIX_BUILD_CORES"
> -               # gevent fails to import zope.interface with Python 2.7
> -               + stdenv.lib.optionalString isPy27 " -k 'not test_gevent'";
> +    # django 1.11 is no longer supported (last version to support Python 2.7) &
> +    # gevent fails to import zope.interface with Python 2.7
> +    + stdenv.lib.optionalString isPy27 " -k 'not test_django and not test_gevent'";

Yep, thank you. I already finished the changes since you mentioned them to me in the other code review. Just testing the builds now.
