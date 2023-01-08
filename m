From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlang: 2022.20 -> 2023.01
Date: Sun, 08 Jan 2023 21:17:46 +0000
Message-ID: <208787.rc1064203707@nixpkgs.nixlore.dev>
In-Reply-To: <208787.rc1064186225@nixpkgs.nixlore.dev>
References: <208787@nixpkgs.nixlore.dev> <208787.rc1064186225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208787#discussion_r1064203707
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -76,12 +96,32 @@ stdenv.mkDerivation rec {
> [...]
> +    If you want to use `-compress`, you need to add `upx` in your build inputs.
> +    If you want to build x11 apps (like examples/2048.v) you will need:
> +    - `xorg.libX11.dev`
> +    - `xorg.libXi.dev`
> +    - `xorg.libXcursor.dev`
> +    - `libGL.dev`
> +    - `freetype`
> +    If you want to build web apps (using `net.http` or `net.websocket`) you will need `openssl`.

It is not needed for V itself to build. However, because V basically transpiles to C, the actual C compiler needs those dependencies if you decide to use the feature.
