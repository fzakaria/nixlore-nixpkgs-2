From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scummvm: 2.5.1 -> 2.6.1
Date: Thu, 22 Dec 2022 04:13:32 +0000
Message-ID: <206562.rc1055076921@nixpkgs.nixlore.dev>
In-Reply-To: <206562.patch.c64055f9c0d3@nixpkgs.nixlore.dev>
References: <206562@nixpkgs.nixlore.dev> <206562.patch.c64055f9c0d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206562#discussion_r1055076921
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/scummvm/default.nix b/pkgs/games/scummvm/default.nix
> @@ -1,15 +1,17 @@
> [...]
> -  version = "2.5.1";
> +  version = "2.6.1";
>  
> -  src = fetchurl {
> -    url = "http://scummvm.org/frs/scummvm/${version}/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-n9jbOORFYUS/jDTazffyBOdfGOjkSOwBzgjOgmoDXwE=";
> +  src = fetchFromGitHub {
> +    owner = "${pname}";

Two things here:
1. you don't have to interpolate - you could just reference it directly: `owner = pname;`, *but*
2. the fact the owner and repo happen to match the pname is a coincidence - the owner isn't a product of `pname`, so please just hardcode both like this `owner = "scummvm";`
