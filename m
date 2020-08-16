From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow openfortivpn to be used on Darwin
Date: Sun, 16 Aug 2020 10:26:57 +0000
Message-ID: <94895.rc471095101@nixpkgs.nixlore.dev>
In-Reply-To: <94895.patch.00037f13b9ab@nixpkgs.nixlore.dev>
References: <94895@nixpkgs.nixlore.dev> <94895.patch.00037f13b9ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94895#discussion_r471095101
X-GitHub-Login: alyssais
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

Is there any reason to believe this will be specific to Linux and Darwin? If not, this should be `platforms.unix`.
