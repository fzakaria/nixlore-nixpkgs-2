From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Fri, 15 Apr 2022 04:52:40 +0000
Message-ID: <168748.rc851054684@nixpkgs.nixlore.dev>
In-Reply-To: <168748.rc851040628@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.rc851040628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851054684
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

ah ok so DT_NEEDED is the section that tools like `ldd` inspect to tell us the dependencies?
