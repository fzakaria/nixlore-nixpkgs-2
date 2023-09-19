From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: define default C&C++ versions for compilers
Date: Tue, 19 Sep 2023 09:56:04 +0000
Message-ID: <255979.rc1329872106@nixpkgs.nixlore.dev>
In-Reply-To: <255979.rc1329332906@nixpkgs.nixlore.dev>
References: <255979@nixpkgs.nixlore.dev> <255979.rc1329332906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255979#discussion_r1329872106
X-GitHub-Login: happysalada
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

We should write a comment to explain that so that the next guy who looks as this doesn't go through the same process.
something like
```
# protobuf needs at least c++14 to be compiled
# if the default is higher don't override it as abseil for example won't be api compatible
```
