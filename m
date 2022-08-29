From: "DanielSiepmann" <DanielSiepmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-signald: fix output path
Date: Mon, 29 Aug 2022 08:52:44 +0000
Message-ID: <188387.rc957056627@nixpkgs.nixlore.dev>
In-Reply-To: <188387.rc956153787@nixpkgs.nixlore.dev>
References: <188387@nixpkgs.nixlore.dev> <188387.rc956153787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188387#discussion_r957056627
X-GitHub-Login: DanielSiepmann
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

I've changed this, as this is used within `Makefile`: https://github.com/hoehermann/purple-signald/blob/v0.11.0/Makefile#L28
But I'm not used to C, Makefile, pkg-config, etc.
But seems like both are used: https://github.com/hoehermann/purple-signald/blob/v0.11.0/Makefile#L26 So I'll update to provide both?

The share doesn't work within nix for pidgin anyway, see: #8999. So not too important for me right now.
