From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: run tests in passthru
Date: Wed, 29 Jun 2022 19:09:39 +0000
Message-ID: <178869.rc910311218@nixpkgs.nixlore.dev>
In-Reply-To: <178869.rc906701760@nixpkgs.nixlore.dev>
References: <178869@nixpkgs.nixlore.dev> <178869.rc906701760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178869#discussion_r910311218
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -177,16 +180,22 @@ stdenv.mkDerivation rec {
> [...]
> -      inherit curlpp coeurl;
> -      haskell-curl = haskellPackages.curl;
> -      ocaml-curly = ocamlPackages.curly;
> -      php-curl = phpExtensions.curl;
> -      pycurl = python3.pkgs.pycurl;
> +      curlWithTests = finalAttrs.finalPackage.overrideAttrs (_: { doCheck = true; });
> +      curlpp = useThisCurl curlpp;
> +      coeurl = useThisCurl coeurl;

As rigorous as it is to ensure all these test-packages are built with this curl, I question slightly how relevant it is - most of these packages are only ever built with one curl, and may not actually build with esoteric/minimal curl builds. How is the tester to know what's supposed to build and what isn't?

It also slightly raises the question whether we're going to do this with all the reverse-dependency passthru.tests we've added. Strictly we should, but in reality it would end up with testers building all kinds of package variants that aren't usually expected.
