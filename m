From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenkey: 0.9 -> 1.2
Date: Sat, 15 Aug 2020 07:15:40 +0000
Message-ID: <95437.rc470948517@nixpkgs.nixlore.dev>
In-Reply-To: <95437.rc470892126@nixpkgs.nixlore.dev>
References: <95437@nixpkgs.nixlore.dev> <95437.rc470892126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95437#discussion_r470948517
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

No, I mean, the only usage of this libraries is the `CDLL` calls in `xlib.py`. I understand that the references will be there anyway, but now it hits me that I don't know the answer to this question:

Say someone is using a `postPatch` hook such as this, does cross compilation attempts use the native or the not native `libX11` for that hook? I feel like it would make sense for stdenv to use the non native for sure, if these deps are also in `buildInputs`, but perhaps this is the default behavior and hence these xorg libs are not needed in `buildInputs` as well.
