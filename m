From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] musescore: 4.0.2 -> 4.1.0
Date: Mon, 17 Jul 2023 12:35:14 +0000
Message-ID: <243298.rc1265292252@nixpkgs.nixlore.dev>
In-Reply-To: <243298.rc1264657850@nixpkgs.nixlore.dev>
References: <243298@nixpkgs.nixlore.dev> <243298.rc1264657850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243298#discussion_r1265292252
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -1,65 +1,140 @@
> [...]
> +  ] ++ lib.optionals stdenv.isLinux [
> +    alsa-lib
>    ];
>  
> +  # Upstream assumes the user has x86_64, and not aarch64
> +  postPatch = lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace build/cmake/SetupBuildEnvironment.cmake \
> +      --replace 'set(CMAKE_OSX_ARCHITECTURES x86_64)' 'set(CMAKE_OSX_ARCHITECTURES ${stdenv.hostPlatform.darwinArch})'

> There is `BUILD_MACOS_APPLE_SILICON`, which can be set to `ON`. It works by clearing out `CMAKE_OSX_ARCHITECTURES`, which (as I understand it) means to build for the native host only. That should also work normally, but I’m not sure what it would do in a cross build.

Cross compilation is a very high ideal for this package IMO. I removed that `substituteInPlace` in favor of the mentioned cmake flag which I think will survive updates better, especially if upstream will rewrite/rename their cmake files.
