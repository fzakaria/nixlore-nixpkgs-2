From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: fix darwin build
Date: Thu, 20 May 2021 08:56:44 +0000
Message-ID: <123782.rc635908394@nixpkgs.nixlore.dev>
In-Reply-To: <123782.patch.db7329356ec1@nixpkgs.nixlore.dev>
References: <123782@nixpkgs.nixlore.dev> <123782.patch.db7329356ec1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123782#discussion_r635908394
X-GitHub-Login: OPNA2608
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

> `value is a set while a Boolean was expected, at <nixpkgs>/pkgs/development/libraries/ffmpeg-full/default.nix:406:21`
```suggestion
    (enableFeature (isLinux && vulkan-loader != null && glslang != null) "libglslang")
```
