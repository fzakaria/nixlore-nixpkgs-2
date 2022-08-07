From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: unbreak on darwin
Date: Sun, 07 Aug 2022 11:13:40 +0000
Message-ID: <185502.rc939649629@nixpkgs.nixlore.dev>
In-Reply-To: <185502.patch.fc497efb7808@nixpkgs.nixlore.dev>
References: <185502@nixpkgs.nixlore.dev> <185502.patch.fc497efb7808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185502#discussion_r939649629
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

This assumes that anything that's not `isLinux` is darwin and goes ahead and installs macos-specific stuff. I don't think we can make that assumption and it's much better to activate the macos-specific stuff when we explicitly detect darwin.
