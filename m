From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.rapidfuzz: 2.13.2 -> 2.13.3 and fix darwin build
Date: Sat, 03 Dec 2022 15:09:08 +0000
Message-ID: <204153.rc1038790117@nixpkgs.nixlore.dev>
In-Reply-To: <204153.rc1038765661@nixpkgs.nixlore.dev>
References: <204153@nixpkgs.nixlore.dev> <204153.rc1038765661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204153#discussion_r1038790117
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
> @@ -51,6 +51,8 @@ buildPythonPackage rec {
>  
>    preBuild = ''
>      export RAPIDFUZZ_BUILD_EXTENSION=1
> +  '' + lib.optionalString (stdenv.isDarwin && stdenv.isx86_64) ''
> +    export CMAKE_ARGS="-DCMAKE_CXX_COMPILER_AR=$AR -DCMAKE_CXX_COMPILER_RANLIB=$RANLIB"
>    '';

Thank you for looking into this, and thank you for printing out those variables too for easier debugging. This is what I notice when I remove the overrides (formatted):

```
CMAKE_AR="/nix/store/xazz27ylsw2304sifcn3d8y2n9vjjy0w-clang-wrapper-11.1.0/bin/ar" ;
CMAKE_C_COMPILER_AR="CMAKE_C_COMPILER_AR-NOTFOUND" ;
CMAKE_CXX_COMPILER_AR="CMAKE_CXX_COMPILER_AR-NOTFOUND";                                                                             
CMAKE_RANLIB="/nix/store/xazz27ylsw2304sifcn3d8y2n9vjjy0w-clang-wrapper-11.1.0/bin/ranlib" ;
CMAKE_C_COMPILER_RANLIB="CMAKE_C_COMPILER_RANLIB-NOTFOUND" ;
CMAKE_CXX_COMPILER_RANLIB="CMAKE_CXX_COMPILER_RANLIB-NOTFOUND"
```

The build still fails, I assume because, for example, `CMAKE_CXX_COMPILER_AR` is not the empty string. I have no idea why this is happening right now myself.
