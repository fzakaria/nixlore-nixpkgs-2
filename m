From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14.{mlir,flang}: init
Date: Thu, 06 Apr 2023 20:07:36 +0000
Message-ID: <163878.rc1160204214@nixpkgs.nixlore.dev>
In-Reply-To: <163878.patch.2cfb66453be2@nixpkgs.nixlore.dev>
References: <163878@nixpkgs.nixlore.dev> <163878.patch.2cfb66453be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163878#discussion_r1160204214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/14/mlir/default.nix b/pkgs/development/compilers/llvm/14/mlir/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  postPatch = lib.optionalString enableRunners ''
> +    for x in **/CMakeLists.txt; do
> +      substituteInPlace "$x" --replace 'if(TARGET ''${LLVM_NATIVE_ARCH})' 'if (1)'
> +    done
> +  '';
> +
> +  postBuild = ''
> +    make ${lib.concatStringsSep " " bins} -j$NIX_BUILD_CORES -l$NIX_BUILD_CORES

I don't think we set -l anymore in stdenv since a few months
