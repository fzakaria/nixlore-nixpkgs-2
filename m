From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add optional libdbusmenu-glib support
Date: Sun, 23 Aug 2020 19:38:49 +0000
Message-ID: <96078.rc475256791@nixpkgs.nixlore.dev>
In-Reply-To: <96078.rc475207195@nixpkgs.nixlore.dev>
References: <96078@nixpkgs.nixlore.dev> <96078.rc475207195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96078#discussion_r475256791
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -110,10 +112,9 @@ in stdenv.mkDerivation rec {
>  
>    preFixup = ''
>      gappsWrapperArgs+=(
> -      --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ stdenv.cc.cc ] }"
> +      --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath ([ stdenv.cc.cc ] ++ stdenv.lib.optional enableLibdbusmenuSupport libdbusmenu-glib) }"

I tried this:

>   runtimeDependencies = [
>     gappsWrapperArgs+=(
>       --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath ([ stdenv.cc.cc ] ++ stdenv.lib.optional enableLibdbusmenuSupport libdbusmenu) }"
>       ${customLanguageWrapperArgs}
>     )
>   ]

But get this error at build:

> error: syntax error, unexpected '+', at ~/nixpkgs/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix:114:21
> (use '--show-trace' to show detailed location information)

Line 114 is the line under "runtimeDependencies = ["
