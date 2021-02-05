From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plata-theme: 0.9.8 -> 0.9.9
Date: Fri, 05 Feb 2021 20:23:56 +0000
Message-ID: <101093.rc571229115@nixpkgs.nixlore.dev>
In-Reply-To: <101093.rc515382242@nixpkgs.nixlore.dev>
References: <101093@nixpkgs.nixlore.dev> <101093.rc515382242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101093#discussion_r571229115
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/plata/default.nix b/pkgs/data/themes/plata/default.nix
> @@ -42,13 +40,12 @@ stdenv.mkDerivation rec {
>    ++ stdenv.lib.optionals mateSupport [ gtk3 marco ]
>    ++ stdenv.lib.optional telegramSupport zip;
>  
> -  buildInputs = [
> -    gdk-pixbuf
> -    librsvg

`librsvg` is not needed or mentioned anywhere in the repo; `inkscape` is used to generate images.

`gdk-pixbuf` seems to be a sanity check, there's not really a reason to require it to build the theme. I added it to `nativeBuildInputs` just in case it causes an error.
