From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: define default C&C++ versions for compilers
Date: Mon, 18 Sep 2023 23:52:38 +0000
Message-ID: <255979.rc1329396343@nixpkgs.nixlore.dev>
In-Reply-To: <255979.rc1329332906@nixpkgs.nixlore.dev>
References: <255979@nixpkgs.nixlore.dev> <255979.rc1329332906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255979#discussion_r1329396343
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
> @@ -80,6 +80,8 @@ let
>        "-Dprotobuf_ABSL_PROVIDER=package"
>      ] ++ lib.optionals (!stdenv.targetPlatform.isStatic) [
>        "-Dprotobuf_BUILD_SHARED_LIBS=ON"
> +    ] ++ lib.optionals (stdenv.cc.cc.defaultCxxStandard < 14) [
> +      "-DCMAKE_CXX_STANDARD=14"

Oh, I understood. The default C++ standard is not the same as the supported C++ standard.

However it looks too superfluous. 
"If the default C++ standard of this compiler is not 14, then force-set the C++ standard to 14".
Why not force-set the C++ standard to 14 and ignore the compiler's default?
