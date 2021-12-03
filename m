From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uwsgi: fix compiling against php 8, bump to 2.0.20
Date: Fri, 03 Dec 2021 00:19:38 +0000
Message-ID: <148163.rc761562018@nixpkgs.nixlore.dev>
In-Reply-To: <148163.rc761559590@nixpkgs.nixlore.dev>
References: <148163@nixpkgs.nixlore.dev> <148163.rc761559590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148163#discussion_r761562018
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/uwsgi/default.nix b/pkgs/servers/uwsgi/default.nix
> @@ -91,12 +92,15 @@ stdenv.mkDerivation rec {
> [...]
> +
>    postPatch = ''
>      for f in uwsgiconfig.py plugins/*/uwsgiplugin.py; do
>        substituteInPlace "$f" \
>          --replace pkg-config "$PKG_CONFIG"
>      done
> -  '';
> +  '' + (lib.optionalString php8 php8_no_version);

yeah, sure. I still lack the skills to write idiomatic nix. let me fix that
