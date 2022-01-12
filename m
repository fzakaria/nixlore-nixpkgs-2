From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python3Packages.funcsigs: disable tests, avoid unittest2
Date: Wed, 12 Jan 2022 00:25:07 +0000
Message-ID: <154658.rc782622603@nixpkgs.nixlore.dev>
In-Reply-To: <154658.rc782606029@nixpkgs.nixlore.dev>
References: <154658@nixpkgs.nixlore.dev> <154658.rc782606029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154658#discussion_r782622603
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/funcsigs/default.nix b/pkgs/development/python-modules/funcsigs/default.nix
> @@ -11,11 +11,14 @@ buildPythonPackage rec {
> [...]
>  
> -  buildInputs = [ unittest2 ];
> -
>    # https://github.com/testing-cabal/funcsigs/issues/10
>    patches = lib.optional (isPyPy && isPy3k) [ ./fix-pypy3-tests.patch ];
>  
> +  # requires, unittest2 and package hasn't been maintained since 2013
> +  doCheck = false;

deprecation has had recent activity upstream. funcsigs is pretty much unmaintained as it's just a backport package. I'm assuming that people still listing this explicitly could be using stdlib.
