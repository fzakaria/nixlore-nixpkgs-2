From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenkey: 0.9 -> 1.2
Date: Fri, 14 Aug 2020 22:42:38 +0000
Message-ID: <95437.rc470894160@nixpkgs.nixlore.dev>
In-Reply-To: <95437.patch.b5caca265e97@nixpkgs.nixlore.dev>
References: <95437@nixpkgs.nixlore.dev> <95437.patch.b5caca265e97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95437#discussion_r470894160
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/screenkey/default.nix b/pkgs/applications/video/screenkey/default.nix
> @@ -1,50 +1,60 @@
> [...]
> +      --replace libXtst.so.6 ${lib.getLib xorg.libXtst}/lib/libXtst.so.6
> +  '';
>  
>    buildInputs = [
> -    gnome3.adwaita-icon-theme
> +    xorg.libX11
> +    xorg.libXtst
> +    gobject-introspection

This should go to `nativeBuildInputs` since it is used for a setup hook. And fix https://github.com/NixOS/nixpkgs/issues/56943 by disabling `strictDeps`.
