From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix compiling and linking the php plugin in uwsgi
Date: Thu, 10 Sep 2020 10:41:46 +0000
Message-ID: <97536.rc486239559@nixpkgs.nixlore.dev>
In-Reply-To: <97536.rc486087145@nixpkgs.nixlore.dev>
References: <97536@nixpkgs.nixlore.dev> <97536.rc486087145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97536#discussion_r486239559
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/uwsgi/default.nix b/pkgs/servers/uwsgi/default.nix
> @@ -83,6 +89,10 @@ stdenv.mkDerivation rec {
>      substituteAll ${./nixos.ini} buildconf/nixos.ini
>    '';
>  
> +  # this is a hack to make the php plugin link with session.so (which on nixos is a separate package)
> +  # the hack works in coordination with ./0002-additional-php-ldflags.patch
> +  UWSGICONFIG_PHP_LDFLAGS = "-Wl,-rpath=${php-embed.extensions.session}/lib/php/extensions/,--library-path=${php-embed.extensions.session}/lib/php/extensions/,-l:session.so";

good point. let me double check this.
thanks for reviewing.
