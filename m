From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: run tests in passthru
Date: Sat, 25 Jun 2022 16:50:34 +0000
Message-ID: <178869.rc906702980@nixpkgs.nixlore.dev>
In-Reply-To: <178869.rc906701760@nixpkgs.nixlore.dev>
References: <178869@nixpkgs.nixlore.dev> <178869.rc906701760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178869#discussion_r906702980
X-GitHub-Login: roberth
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

I didn't actually want to repeat `.simple` here, but I don't think we have an `overridePackages` to complement `callPackages` yet. That could use `recurseForDerivations` to do the right thing.
