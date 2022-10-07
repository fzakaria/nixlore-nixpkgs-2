From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.1.3 -> 3.2.1, add aarch64-darwin support
Date: Fri, 07 Oct 2022 18:52:16 +0000
Message-ID: <194937.rc990413075@nixpkgs.nixlore.dev>
In-Reply-To: <194937.rc990217581@nixpkgs.nixlore.dev>
References: <194937@nixpkgs.nixlore.dev> <194937.rc990217581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194937#discussion_r990413075
X-GitHub-Login: veprbl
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

The `/build` and `/source` parts of the path should not be hardcoded. Do
```
preBuild = ''
    export LD_LIBRARY_PATH=$PWD/utils
'';
```
Or check if one can remove the `"-DCMAKE_SKIP_BUILD_RPATH=ON"` option that is set above.
