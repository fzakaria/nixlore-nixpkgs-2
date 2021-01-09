From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: 0.10.0 -> 1.0.3
Date: Sat, 09 Jan 2021 18:57:30 +0000
Message-ID: <108004.rc554460284@nixpkgs.nixlore.dev>
In-Reply-To: <108004.rc554457508@nixpkgs.nixlore.dev>
References: <108004@nixpkgs.nixlore.dev> <108004.rc554457508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108004#discussion_r554460284
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxkbcommon/default.nix b/pkgs/development/libraries/libxkbcommon/default.nix
> @@ -1,30 +1,47 @@
> [...]
> +  nativeBuildInputs = [ meson ninja pkg-config yacc doxygen ];
> +  buildInputs = [ xkeyboard_config libxcb libxml2 ];
> +  checkInputs = [ python3 ];
>  
>    mesonFlags = [
> -    "-Denable-wayland=false"
>      "-Dxkb-config-root=${xkeyboard_config}/etc/X11/xkb"
> +    "-Dxkb-config-extra-path=/etc/xkb" # default=$sysconfdir/xkb ($out/etc)

@jtojnar yes, but IMO it shouldn't really matter how we configure this (both approaches have their advantages and drawbacks). Thanks but I hope you don't mind if I ignore this (I'll go ahead and merge it before we're going towards bikeshedding).
