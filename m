From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Various cross compilation fixes
Date: Sat, 27 Aug 2022 17:12:56 +0000
Message-ID: <187797.rc956604132@nixpkgs.nixlore.dev>
In-Reply-To: <187797.rc954418610@nixpkgs.nixlore.dev>
References: <187797@nixpkgs.nixlore.dev> <187797.rc954418610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187797#discussion_r956604132
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -100,6 +100,10 @@ in stdenv.mkDerivation rec {
>    NIX_LDFLAGS = lib.optionalString x11Support "-lX11 -lXext "
>      + lib.optionalString stdenv.isDarwin "-framework CoreFoundation";
>  
> +  # These flags are not supported and cause the build
> +  # to fail, even when cross compilation itself works.
> +  dontAddWafCrossFlags = true;
> +

Ok, I can build with wayland support and it apparently works. Here's a screenshot of mpv compiled for armv6 running in weston (under X.org):

![image](https://user-images.githubusercontent.com/2817565/187040835-2229a8db-eb58-42d1-bd33-5b59dfe10fe4.png)
