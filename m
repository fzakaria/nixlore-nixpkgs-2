From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: cmake build and SSE
Date: Tue, 10 Aug 2021 11:55:06 +0000
Message-ID: <133258.rc685947126@nixpkgs.nixlore.dev>
In-Reply-To: <133258.rc685908599@nixpkgs.nixlore.dev>
References: <133258@nixpkgs.nixlore.dev> <133258.rc685908599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133258#discussion_r685947126
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
> @@ -48,29 +50,54 @@ stdenv.mkDerivation rec {
> [...]
> +    cmake . -DCMAKE_INSTALL_PREFIX=$out ${builtins.toString cmakeFlags}
> +
> +    runHook postConfigure
>    '';
>  
> -  postInstall = ''
> -    cp export/fortran/libint_f.mod $out/include/
> +  buildPhase = ''

The nixpkgs CMake buildPhase does something like `mkdir build && cd build && cmake ../`. In this case this doesn't work for *some* reason (many includes suddenly missing). It works more or less fine with a in-source-tree build.
