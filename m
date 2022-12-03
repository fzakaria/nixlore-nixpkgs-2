From: "maxbachmann" <maxbachmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.rapidfuzz: 2.13.2 -> 2.13.3 and fix darwin build
Date: Sat, 03 Dec 2022 11:25:06 +0000
Message-ID: <204153.rc1038765661@nixpkgs.nixlore.dev>
In-Reply-To: <204153.patch.13d189d68649@nixpkgs.nixlore.dev>
References: <204153@nixpkgs.nixlore.dev> <204153.patch.13d189d68649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204153#discussion_r1038765661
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

rapidfuzz `v2.13.3` will now always set these variables when they are not set yet: https://github.com/maxbachmann/RapidFuzz/commit/fe82774ae7388d27d499f6774aa8a8ba184f4134. So this should not be needed after upgrading it here in nixos
