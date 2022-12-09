From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] or-tools: enable cross-compilation
Date: Fri, 09 Dec 2022 17:23:27 +0000
Message-ID: <205199.rc1044665800@nixpkgs.nixlore.dev>
In-Reply-To: <205199.rc1044247729@nixpkgs.nixlore.dev>
References: <205199@nixpkgs.nixlore.dev> <205199.rc1044247729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205199#discussion_r1044665800
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/or-tools/default.nix b/pkgs/development/libraries/science/math/or-tools/default.nix
> @@ -41,30 +41,38 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  # or-tools normally attempts to build Protobuf for the build platform when
> +  # cross-compiling. Instead, just tell it where to find protoc.
> +  postPatch = ''
> +    echo "set(PROTOC_PRG $(type -p protoc))" > cmake/host.cmake

Hardcoding the path is problematic because we need the version of protoc (from build platform protobuf) to match the version of host platform protobuf. On 32-bit platforms, an older version of protobuf is currently used, and `python3Packages.protobuf` uses `propagatedNativeBuildInputs` to get the matching version of protoc in `PATH`, but if we used `buildPackages.protobuf`, we would get a newer version.

If we just do `set(PROTOC_PRG protoc)`, then CMake interprets it as a target rather than a path.

Lastly, if `type -p` fails, `PROTO_PRG` will be empty and the build will fail, so it won't really be a silent failure.
