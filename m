From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waybar: use upstream service file
Date: Fri, 21 Jul 2023 21:16:07 +0000
Message-ID: <242728.rc1271116796@nixpkgs.nixlore.dev>
In-Reply-To: <242728@nixpkgs.nixlore.dev>
References: <242728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242728#discussion_r1271116796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -65,28 +68,17 @@ stdenv.mkDerivation rec {
> [...]
> +    ++ lib.optional withMediaPlayer gobject-introspection;
>  
> -  propagatedBuildInputs = lib.optionals withMediaPlayer [
> -    glib
> -    playerctl
> -    python3.pkgs.pygobject3
> -  ];
> +  propagatedBuildInputs = lib.optionals withMediaPlayer [ glib playerctl python3.pkgs.pygobject3 ];

We shouldn't change the formatting here, one item per line is actually better git diffable.
