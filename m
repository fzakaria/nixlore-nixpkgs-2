From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: append $ORIGIN to Runpaths
Date: Thu, 13 Apr 2023 20:52:34 +0000
Message-ID: <226038.rc1166014222@nixpkgs.nixlore.dev>
In-Reply-To: <226038.patch.97870fb60c2d@nixpkgs.nixlore.dev>
References: <226038@nixpkgs.nixlore.dev> <226038.patch.97870fb60c2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226038#discussion_r1166014222
X-GitHub-Login: SomeoneSerge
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

Btw, I wanted to name this `autoPatchelfAppendRunpaths` so that it would be clear which hook this variable is picked up by, but it was a little too mouthful
