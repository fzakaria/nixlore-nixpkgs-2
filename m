From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.1.3 -> 3.2.1, add aarch64-darwin support
Date: Sat, 08 Oct 2022 17:10:00 +0000
Message-ID: <194937.rc990665294@nixpkgs.nixlore.dev>
In-Reply-To: <194937.rc990660277@nixpkgs.nixlore.dev>
References: <194937@nixpkgs.nixlore.dev> <194937.rc990660277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194937#discussion_r990665294
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -167,22 +164,33 @@ in stdenv.mkDerivation rec {
> [...]
>  
>      # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
>      "-DCMAKE_SKIP_BUILD_RPATH=ON"
>    ];
>  
> +  # [ 57%] Generating LightThemeAsCeeCode.h...
> +  # ../../utils/image-compiler: error while loading shared libraries:
> +  # lib-theme.so: cannot open shared object file: No such file or directory

The `image-compiler` is only compiled and run [at build time](https://github.com/audacity/audacity/blob/master/libraries/image-compiler/CMakeLists.txt#L2-L4), it is not deployed as part of Audacity.
