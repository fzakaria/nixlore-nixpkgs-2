From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Fri, 15 Apr 2022 04:44:23 +0000
Message-ID: <168748.rc851052740@nixpkgs.nixlore.dev>
In-Reply-To: <168748.rc851040628@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.rc851040628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851052740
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

> DT_NEEDED

ELF allows to announce in advance which shared libraries will need to be resolved and loaded at runtime, you can read it e.g. with `patchelf --print-needed lib/libcudnn_cnn_infer.so`. What I wanted to achieve with `find ... ldd | grep` and what I'm now achieving with autoPatchelf is that at least the dependencies declared in this way must be discoverable through runpath. Of course, libcuda has to be handled separately, we just... keep her in mind :(
