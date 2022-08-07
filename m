From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: unbreak on darwin
Date: Sun, 07 Aug 2022 17:23:02 +0000
Message-ID: <185502.rc939698433@nixpkgs.nixlore.dev>
In-Reply-To: <185502.rc939649629@nixpkgs.nixlore.dev>
References: <185502@nixpkgs.nixlore.dev> <185502.rc939649629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185502#discussion_r939698433
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sioyek/default.nix b/pkgs/applications/misc/sioyek/default.nix
> @@ -25,29 +26,44 @@ stdenv.mkDerivation rec {
> [...]
> +      --replace "-lmupdf-threads" "-lgumbo -lharfbuzz -lfreetype -ljbig2dec -ljpeg -lopenjp2"
>      substituteInPlace pdf_viewer/main.cpp \
>        --replace "/usr/share/sioyek" "$out/share" \
>        --replace "/etc/sioyek" "$out/etc"
>    '';
>  
> -  postInstall = ''
> +  postInstall = if stdenv.isLinux then ''

This'll work, but I think what I meant was that darwin should have the special case, and all the other paths should follow the "linux" approach. Other platforms are likely to be much more like linux than macos.
