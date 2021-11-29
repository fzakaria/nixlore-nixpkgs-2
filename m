From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] tribler: 7.4.4 -> 7.10.0
Date: Mon, 29 Nov 2021 19:55:54 +0000
Message-ID: <147918.rc758689942@nixpkgs.nixlore.dev>
In-Reply-To: <147918.patch.5f3910258997@nixpkgs.nixlore.dev>
References: <147918@nixpkgs.nixlore.dev> <147918.patch.5f3910258997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147918#discussion_r758689942
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2/2.nix b/pkgs/development/python-modules/jinja2/2.nix
> @@ -24,7 +24,7 @@ buildPythonPackage rec {
>    doCheck = !stdenv.is32bit || isPy3k;
>  
>    checkPhase = ''
> -    pytest -v tests
> +    pytest -v tests -W ignore::ResourceWarning -W ignore::DeprecationWarning

This change should have gotten its own commit. Instead it was stuffed into `tribler:  7.4.4 -> 7.10.0`.
