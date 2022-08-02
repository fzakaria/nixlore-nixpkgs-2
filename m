From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: add cuda features, jellyfin-ffmpeg: fix CUDA tonemap
Date: Tue, 02 Aug 2022 18:20:56 +0000
Message-ID: <178278.rc935894656@nixpkgs.nixlore.dev>
In-Reply-To: <178278.rc935763321@nixpkgs.nixlore.dev>
References: <178278@nixpkgs.nixlore.dev> <178278.rc935763321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178278#discussion_r935894656
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg-full/default.nix b/pkgs/development/libraries/ffmpeg-full/default.nix
> @@ -327,6 +330,8 @@ stdenv.mkDerivation rec {
>      #(enableFeature avisynth "avisynth")
>      (enableFeature (bzip2 != null) "bzlib")
>      (enableFeature (celt != null) "libcelt")
> +    (enableFeature cuda "cuda")
> +    (enableFeature (clang != null && cuda-llvm) "cuda-llvm")

Both:
* `./configure --disable-cuda --enable-cuda-llvm`
* `./configure --enable-cuda --disable-cuda-llvm`

execute successfuly for me. But I am not sure whether it makes sense to have one, but not the other in a real-life scenario.
