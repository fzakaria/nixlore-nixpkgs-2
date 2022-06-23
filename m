From: "Maverickzero" <Maverickzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 5.10.{4,6} -> 5.11.1
Date: Thu, 23 Jun 2022 08:37:26 +0000
Message-ID: <178587.c1164120507@nixpkgs.nixlore.dev>
In-Reply-To: <178587@nixpkgs.nixlore.dev>
References: <178587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178587#issuecomment-1164120507
X-GitHub-Login: Maverickzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wrote this patch that updates to 5.11.0.3540 and adds Linux screen sharing support on wayland. Should I make another PR for it or you want to cherry-pick?
> 
> ```diff
> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> index 65c7942b5b3..1d73939b287 100644
> --- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> +++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -1,6 +1,7 @@
>  { stdenv
>  , lib
>  , fetchurl
> +, pipewire
>  , makeWrapper
>  , xar
>  , cpio
> @@ -46,7 +47,7 @@ let
>    version = {
>      aarch64-darwin = "5.11.0.8323";
>      x86_64-linux = "5.11.0.8323";
> -    x86_64-linux = "5.10.4.2845";
> +    x86_64-linux = "5.11.0.3540";
>     }.${system} or throwSystem;
>  
>    srcs = {
> @@ -60,7 +61,7 @@ let
>      };
>      x86_64-linux = fetchurl {
>        url = "https://zoom.us/client/${version}/zoom_x86_64.pkg.tar.xz";
> -      sha256 = "9gspydrGaEjzAM0nK1u0XNm07HTupJ2wnPxCFWy+Nts=";
> +      sha256 = "sha256-ruw6ZKZo4spY9H8yQmMYKJKRi0ZNXf1+BlhLqdPazIw=";
>      };
>    };
>  
> @@ -76,6 +77,7 @@ let
>      expat
>      libdrm
>      libGL
> +    pipewire
>      fontconfig
>      freetype
>      gtk3
> ```

Either is fine by me, maybe it is just simpler for you to make a PR? Then I can close this one. Does it already work for you btw? It still gives me an error about os support, since it reads the os name from /etc/os-release
