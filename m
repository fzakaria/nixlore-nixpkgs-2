From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] musescore: 4.0.2 -> 4.1.0
Date: Sun, 16 Jul 2023 10:35:37 +0000
Message-ID: <243298.rc1264657850@nixpkgs.nixlore.dev>
In-Reply-To: <243298.patch.8895d5561454@nixpkgs.nixlore.dev>
References: <243298@nixpkgs.nixlore.dev> <243298.patch.8895d5561454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243298#discussion_r1264657850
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

I wonder whether this can be set with a `cmakeFlag` (question for @reckenrode ).
