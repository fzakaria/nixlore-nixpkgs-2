From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.icontract: 2.6.1 -> 2.6.2
Date: Sat, 30 Jul 2022 13:54:20 +0000
Message-ID: <183940.rc933809357@nixpkgs.nixlore.dev>
In-Reply-To: <183940.patch.6fda0ebc8c9c@nixpkgs.nixlore.dev>
References: <183940@nixpkgs.nixlore.dev> <183940.patch.6fda0ebc8c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183940#discussion_r933809357
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icontract/default.nix b/pkgs/development/python-modules/icontract/default.nix
> @@ -30,6 +33,16 @@ buildPythonPackage rec {
>      hash = "sha256-QyuegyjVyRLQS0DjBJXpTDNeBM7LigGJ5cztVOO7e3Y=";
>    };
>  
> +  patches = [
> +    # fix needs an old version of deal to comply with the tests
> +    # see https://github.com/Parquery/icontract/issues/244
> +    (fetchpatch {
> +      url = "https://github.com/Parquery/icontract/commit/7cfdba4116cf2faa9f86c626023c886aee292312.patch";

The commit that actually made it into upstream master was https://github.com/Parquery/icontract/commit/6b1c10f16d5d55d22b8207fc334001cc03c09be1 (again, presumably a rebase-merge)
