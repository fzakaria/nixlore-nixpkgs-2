From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcr: fix build on darwin
Date: Wed, 17 Aug 2022 15:29:45 +0000
Message-ID: <185707.rc948107738@nixpkgs.nixlore.dev>
In-Reply-To: <185707.patch.0b5320544311@nixpkgs.nixlore.dev>
References: <185707@nixpkgs.nixlore.dev> <185707.patch.0b5320544311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185707#discussion_r948107738
X-GitHub-Login: jtojnar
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

GCR 4 will be a different package since they do not have compatible ABI. Also no need to specify fixme’s that will break loudly on update.
