From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: run tests in passthru
Date: Wed, 29 Jun 2022 07:57:43 +0000
Message-ID: <178869.rc909317347@nixpkgs.nixlore.dev>
In-Reply-To: <178869.patch.47b58ff43eba@nixpkgs.nixlore.dev>
References: <178869@nixpkgs.nixlore.dev> <178869.patch.47b58ff43eba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178869#discussion_r909317347
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -177,16 +182,23 @@ stdenv.mkDerivation rec {
> [...]
>      inherit opensslSupport openssl;
>      tests = {
> -      inherit curlpp coeurl;
> -      haskell-curl = haskellPackages.curl;
> -      ocaml-curly = ocamlPackages.curly;
> -      php-curl = phpExtensions.curl;
> -      pycurl = python3.pkgs.pycurl;
> +      withCheck = finalAttrs.finalPackage.overrideAttrs (_: { doCheck = true; });

This one should be a channel blocker if it fails. It should be added to release.nix for the nixpkgs and nixos jobs.
