From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.6.8 -> 0.7.4
Date: Wed, 28 Oct 2020 02:08:14 +0000
Message-ID: <101873.rc513136854@nixpkgs.nixlore.dev>
In-Reply-To: <101873.rc513002232@nixpkgs.nixlore.dev>
References: <101873@nixpkgs.nixlore.dev> <101873.rc513002232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101873#discussion_r513136854
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
> @@ -7,21 +7,21 @@ assert z3Support -> z3 != null && stdenv.lib.versionAtLeast z3.version "4.6.0";
>  assert cvc4Support -> cvc4 != null && cln != null && gmp != null;
>  
>  let
> -  jsoncppURL = "https://github.com/open-source-parsers/jsoncpp/archive/1.9.2.tar.gz";
> +  jsoncppURL = "https://github.com/open-source-parsers/jsoncpp/archive/1.9.3.tar.gz";
>    jsoncpp = fetchzip {
>      url = jsoncppURL;

The jsoncppURL is used in a replace statement further in the recipe, but indeed it's good to factor the version out of it, and while I was at it, I updated to 1.9.4 which is the latest release.
