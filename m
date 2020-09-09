From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow openfortivpn to be used on Darwin
Date: Wed, 09 Sep 2020 16:47:53 +0000
Message-ID: <94895.rc485767751@nixpkgs.nixlore.dev>
In-Reply-To: <94895.rc471095101@nixpkgs.nixlore.dev>
References: <94895@nixpkgs.nixlore.dev> <94895.rc471095101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94895#discussion_r485767751
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openfortivpn/default.nix b/pkgs/tools/networking/openfortivpn/default.nix
> @@ -29,6 +29,6 @@ in stdenv.mkDerivation {
>      homepage = "https://github.com/adrienverge/openfortivpn";
>      license = stdenv.lib.licenses.gpl3;
>      maintainers = [ stdenv.lib.maintainers.madjar ];
> -    platforms = stdenv.lib.platforms.linux;
> +    platforms = with stdenv.lib.platforms; linux ++ darwin;

I think it may work outside Linux and macOS if the user set the route theirselves afterwards, but I don't think this is recommended anywhere in documentation (or there is instructions for it).
