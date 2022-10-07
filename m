From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.1.3 -> 3.2.1, add aarch64-darwin support
Date: Fri, 07 Oct 2022 15:42:10 +0000
Message-ID: <194937.rc990224428@nixpkgs.nixlore.dev>
In-Reply-To: <194937.rc990217581@nixpkgs.nixlore.dev>
References: <194937@nixpkgs.nixlore.dev> <194937.rc990217581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194937#discussion_r990224428
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -167,18 +166,20 @@ in stdenv.mkDerivation rec {
> [...]
>      "-Daudacity_use_ffmpeg=loaded"
> +    "-Daudacity_has_vst3=Off"
>  
>      # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
>      "-DCMAKE_SKIP_BUILD_RPATH=ON"
>    ];
>  
> +  LD_LIBRARY_PATH = "/build/source/build/utils/";

To work around the following error (Linux-only):

```
[ 57%] Generating LightThemeAsCeeCode.h...
../../utils/image-compiler: error while loading shared libraries: lib-theme.so: cannot open shared object file: No such file or directory
```
