From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waybar: use upstream service file
Date: Sat, 22 Jul 2023 06:25:16 +0000
Message-ID: <242728.rc1271255635@nixpkgs.nixlore.dev>
In-Reply-To: <242728.rc1271116796@nixpkgs.nixlore.dev>
References: <242728@nixpkgs.nixlore.dev> <242728.rc1271116796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242728#discussion_r1271255635
X-GitHub-Login: m-bdf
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

That was just for consistency, should I then change all the other lists in this file?
