From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Fri, 15 Apr 2022 04:32:01 +0000
Message-ID: <168748.rc851049935@nixpkgs.nixlore.dev>
In-Reply-To: <168748.rc851040628@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.rc851040628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851049935
X-GitHub-Login: samuela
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

I'm not familiar with DT_NEEDED but `libcuda.so.1` has historically been the Achilles heel of autoPatchelfHook. It's my hope that https://github.com/NixOS/nixpkgs/pull/167397 mitigates this pain somewhat.
