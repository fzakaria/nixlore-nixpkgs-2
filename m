From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix compiling and linking the php plugin in uwsgi
Date: Sun, 20 Dec 2020 23:53:22 +0000
Message-ID: <97536.rc546454726@nixpkgs.nixlore.dev>
In-Reply-To: <97536.patch.e189177c26a5@nixpkgs.nixlore.dev>
References: <97536@nixpkgs.nixlore.dev> <97536.patch.e189177c26a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97536#discussion_r546454726
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/uwsgi/default.nix b/pkgs/servers/uwsgi/default.nix
> @@ -83,6 +89,12 @@ stdenv.mkDerivation rec {
>      substituteAll ${./nixos.ini} buildconf/nixos.ini
>    '';
>  
> +  # this is a hack to make the php plugin link with session.so (which on nixos is a separate package)
> +  # the hack works in coordination with ./0002-additional-php-ldflags.patch
> +  UWSGICONFIG_PHP_LDFLAGS = if (builtins.any (x: x.name == "php") needed)

Can you use `stdenv.lib.optionalString` here? Maybe also `concatStringsSep ","` to break up the line.
