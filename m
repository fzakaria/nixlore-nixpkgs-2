From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] haskellPackages.hakyll: fix build
Date: Thu, 10 Sep 2020 00:37:18 +0000
Message-ID: <97563.rc485995666@nixpkgs.nixlore.dev>
In-Reply-To: <97563.patch.2be6b34280a0@nixpkgs.nixlore.dev>
References: <97563@nixpkgs.nixlore.dev> <97563.patch.2be6b34280a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97563#discussion_r485995666
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -144,7 +144,22 @@ self: super: {
> [...]
>        testToolDepends = [];
>      }))
> -    else super.hakyll;
> +    else overrideCabal super.hakyll {
> +      patches = [
> +        (pkgs.fetchpatch {
> +          url = "https://github.com/jaspervdj/hakyll/pull/787/commits/b71955f7db1fd6532d3988be671281d1f6fcdd1d.patch";
> +          sha256 = "Q9dFJpd9vmV1StjBpscDymprdF0Cdfil/tHD6c/ejBs=";

These sha256 hashes look strange?  Are they base64 encoded or something?

I didn't even realize this was legal.
