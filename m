From: "maxbachmann" <maxbachmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.rapidfuzz: 2.13.2 -> 2.13.3 and fix darwin build
Date: Sat, 03 Dec 2022 16:06:44 +0000
Message-ID: <204153.rc1038803178@nixpkgs.nixlore.dev>
In-Reply-To: <204153.rc1038765661@nixpkgs.nixlore.dev>
References: <204153@nixpkgs.nixlore.dev> <204153.rc1038765661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204153#discussion_r1038803178
X-GitHub-Login: maxbachmann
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

Yes I guess in this case setting it yourself is probably the right solution. Not sure where this is set right now.
