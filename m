From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenkey: 0.9 -> 1.2
Date: Sun, 16 Aug 2020 14:25:24 +0000
Message-ID: <95437.rc471119127@nixpkgs.nixlore.dev>
In-Reply-To: <95437.rc470892126@nixpkgs.nixlore.dev>
References: <95437@nixpkgs.nixlore.dev> <95437.rc470892126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95437#discussion_r471119127
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/screenkey/default.nix b/pkgs/applications/video/screenkey/default.nix
> @@ -1,50 +1,60 @@
> [...]
> +      --replace libX11.so.6 ${lib.getLib xorg.libX11}/lib/libX11.so.6 \
> +      --replace libXtst.so.6 ${lib.getLib xorg.libXtst}/lib/libXtst.so.6
> +  '';
>  
>    buildInputs = [
> -    gnome3.adwaita-icon-theme
> +    xorg.libX11
> +    xorg.libXtst

Putting these xorg deps in `buildInputs` is more explicit IMO. But I'm not strongly opinionated so whatever you say @jtojnar.
