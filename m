From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: fix darwin build
Date: Thu, 20 May 2021 09:26:34 +0000
Message-ID: <123782.rc635931113@nixpkgs.nixlore.dev>
In-Reply-To: <123782.rc635908394@nixpkgs.nixlore.dev>
References: <123782@nixpkgs.nixlore.dev> <123782.rc635908394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123782#discussion_r635931113
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg-full/default.nix b/pkgs/development/libraries/ffmpeg-full/default.nix
> @@ -404,7 +403,7 @@ stdenv.mkDerivation rec {
>      (enableFeature (zeromq4 != null) "libzmq")
>      (enableFeature (zlib != null) "zlib")
>      (enableFeature (isLinux && vulkan-loader != null) "vulkan")
> -    (enableFeature (glslang != null) "libglslang")
> +    (enableFeature (isLinux && vulkan-loader && glslang != null) "libglslang")

Whoops! Thanks, looks better now. 🙂
