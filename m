From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Fri, 15 Apr 2022 03:57:14 +0000
Message-ID: <168748.rc851042290@nixpkgs.nixlore.dev>
In-Reply-To: <168748.rc851040628@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.rc851040628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851042290
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -48,7 +52,7 @@ in stdenv.mkDerivation {
>  
>      function fixRunPath {
>        p=$(patchelf --print-rpath $1)
> -      patchelf --set-rpath "''${p:+$p:}${lib.makeLibraryPath [ stdenv.cc.cc cudatoolkit.lib ]}:${cudatoolkit}/lib:\$ORIGIN/" $1
> +      patchelf --set-rpath "''${p:+$p:}${lib.makeLibraryPath [ cc.cc libcublas zlib ]}:\$ORIGIN/" $1

All of these things are part of DT_NEEDED, all of these things are found through Runpath.
The only thing that isn't part of Runpath by the time I run ldd is libcuda, which isn't part of NEEDED, but must be dlopen()ed at runtime, I guess.
