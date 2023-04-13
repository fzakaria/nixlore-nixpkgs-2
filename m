From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: append $ORIGIN to Runpaths
Date: Thu, 13 Apr 2023 22:57:36 +0000
Message-ID: <226038.rc1166101874@nixpkgs.nixlore.dev>
In-Reply-To: <226038.rc1166014222@nixpkgs.nixlore.dev>
References: <226038@nixpkgs.nixlore.dev> <226038.rc1166014222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226038#discussion_r1166101874
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix b/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix
> @@ -38,6 +38,12 @@ backendStdenv.mkDerivation {
>      stdenv.cc.cc.lib
>    ];
>  
> +  # Picked up by autoPatchelf
> +  # Needed e.g. for libnvrtc to locate (dlopen) libnvrtc-builtins
> +  appendRunpaths = [

I would rather have the long, complex name. There is no point trying to provide short names, that give little indication of how they work. Also, this variable should not be used too often. The only reason the other variables are so short is mostly historical. runtimeDependencies was already a mistake. Let's not clutter the namespace with more generic variables. More recent additions are of the form `autoPatchelfIgnoreMissingDeps`.
