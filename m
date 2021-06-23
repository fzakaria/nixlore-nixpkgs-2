From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poppler: 21.05.0 -> 21.06.01
Date: Wed, 23 Jun 2021 11:21:20 +0000
Message-ID: <127832.rc656999914@nixpkgs.nixlore.dev>
In-Reply-To: <127832.patch.a4e85ae2b88d@nixpkgs.nixlore.dev>
References: <127832@nixpkgs.nixlore.dev> <127832.patch.a4e85ae2b88d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127832#discussion_r656999914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/poppler/0.61.nix b/pkgs/development/libraries/poppler/0.61.nix
> @@ -12,25 +27,38 @@ let
>    mkFlag = optset: flag: "-DENABLE_${flag}=${if optset then "on" else "off"}";
>  in
>  stdenv.mkDerivation rec {
> -  name = "poppler-${suffix}-${version}";
> +  pname = "poppler-${suffix}";
> +  inherit version;

Why not just move version to here?
