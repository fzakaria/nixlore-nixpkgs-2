From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow openfortivpn to be used on Darwin
Date: Wed, 09 Sep 2020 16:46:23 +0000
Message-ID: <94895.rc485766606@nixpkgs.nixlore.dev>
In-Reply-To: <94895.rc471095101@nixpkgs.nixlore.dev>
References: <94895@nixpkgs.nixlore.dev> <94895.rc471095101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94895#discussion_r485766606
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

Upstream explicitly recommends only Linux and Darwin: https://github.com/adrienverge/openfortivpn#installing-existing-packages

Maybe it works in other systems, but I don't think so (it needs some specific tooling in Linux and macOS to set the routes after connection).
