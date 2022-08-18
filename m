From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcr: fix build on darwin
Date: Thu, 18 Aug 2022 00:42:37 +0000
Message-ID: <185707.rc948554500@nixpkgs.nixlore.dev>
In-Reply-To: <185707.rc948107738@nixpkgs.nixlore.dev>
References: <185707@nixpkgs.nixlore.dev> <185707.rc948107738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185707#discussion_r948554500
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gcr/default.nix b/pkgs/development/libraries/gcr/default.nix
> @@ -83,17 +85,22 @@ stdenv.mkDerivation rec {
> [...]
> +    "-Dsystemd=disabled"
>    ];
>  
>    doCheck = false; # fails 21 out of 603 tests, needs dbus daemon
>  
>    PKG_CONFIG_SYSTEMD_SYSTEMDUSERUNITDIR = "${placeholder "out"}/lib/systemd/user";
>  
> +  # FIXME: drop meson_post_install.py on 3.90+

Fixme removed. Thanks!
