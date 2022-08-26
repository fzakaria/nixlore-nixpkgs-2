From: "hufman" <hufman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-signald: fix output path
Date: Fri, 26 Aug 2022 15:18:19 +0000
Message-ID: <188387.rc956153787@nixpkgs.nixlore.dev>
In-Reply-To: <188387.patch.d62730e1adaf@nixpkgs.nixlore.dev>
References: <188387@nixpkgs.nixlore.dev> <188387.patch.d62730e1adaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188387#discussion_r956153787
X-GitHub-Login: hufman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-signald/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-signald/default.nix
> @@ -19,9 +19,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    PKG_CONFIG_PURPLE_PLUGINDIR = "${placeholder "out"}/lib/purple-2";
> -  PKG_CONFIG_PURPLE_DATADIR = "${placeholder "out"}/share";
> -
> -  installFlags = [ "DESTDIR=$(out)" ];
> +  PKG_CONFIG_PIDGIN_DATADIR = "${placeholder "out"}/share";

I think it should still use `PKG_CONFIG_PURPLE_DATADIR`, so that Finch and other clients can use it, but the installFlags are probably causing the problem.
