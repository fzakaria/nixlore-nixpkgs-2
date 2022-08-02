From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: add cuda features, jellyfin-ffmpeg: fix CUDA tonemap
Date: Tue, 02 Aug 2022 18:38:47 +0000
Message-ID: <178278.rc935909722@nixpkgs.nixlore.dev>
In-Reply-To: <178278.rc935763321@nixpkgs.nixlore.dev>
References: <178278@nixpkgs.nixlore.dev> <178278.rc935763321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178278#discussion_r935909722
X-GitHub-Login: winterqt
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

I was just wondering that to see if there would be conflicts that would require assertions.
