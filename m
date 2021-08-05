From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispell: switch to working src url
Date: Thu, 05 Aug 2021 14:40:58 +0000
Message-ID: <132790.rc683519168@nixpkgs.nixlore.dev>
In-Reply-To: <132790.patch.8242356aba36@nixpkgs.nixlore.dev>
References: <132790@nixpkgs.nixlore.dev> <132790.patch.8242356aba36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132790#discussion_r683519168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ispell/default.nix b/pkgs/tools/text/ispell/default.nix
> @@ -5,7 +5,10 @@ stdenv.mkDerivation rec {
>    version = "3.4.00";
>  
>    src = fetchurl {
> -    url = "http://fmg-www.cs.ucla.edu/geoff/tars/${pname}-${version}.tar.gz";
> +    urls = [
> +      "https://www.cs.hmc.edu/~geoff/tars/${pname}-${version}.tar.gz"
> +      "http://fmg-www.cs.ucla.edu/geoff/tars/${pname}-${version}.tar.gz"
> +    ];

We don't need a not working mirror. lets switch to https://www.cs.hmc.edu/~geoff/ispell.html fully.
