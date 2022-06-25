From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: run tests in passthru
Date: Sat, 25 Jun 2022 16:36:02 +0000
Message-ID: <178869.rc906701760@nixpkgs.nixlore.dev>
In-Reply-To: <178869.patch.47b58ff43eba@nixpkgs.nixlore.dev>
References: <178869@nixpkgs.nixlore.dev> <178869.patch.47b58ff43eba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178869#discussion_r906701760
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

```nix
      fetchpatch = tests.fetchpatch.simple.override { fetchpatch = fetchpatch.override { fetchurl = useThisCurl fetchurl; }; };
```

where `tests` is `pkgs.tests`.

Haven't tried this, but would be pretty great to have something like this.
Also would be nice to have a direct fetchurl test. :shrug:
