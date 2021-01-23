From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_11: Fix cross compilation
Date: Sat, 23 Jan 2021 17:28:55 +0000
Message-ID: <110610.rc563177569@nixpkgs.nixlore.dev>
In-Reply-To: <110610.patch.266f20d8869f@nixpkgs.nixlore.dev>
References: <110610@nixpkgs.nixlore.dev> <110610.patch.266f20d8869f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110610#discussion_r563177569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/llvm.nix b/pkgs/development/compilers/llvm/11/llvm.nix
> @@ -122,7 +122,7 @@ in stdenv.mkDerivation (rec {
>      "-DCAN_TARGET_i386=false"
>    ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
>      "-DCMAKE_CROSSCOMPILING=True"
> -    "-DLLVM_TABLEGEN=${buildPackages.llvm_10}/bin/llvm-tblgen"
> +    "-DLLVM_TABLEGEN=${buildPackages.llvm_11}/bin/llvm-tblgen"

Can you make this dynamic based on the llvm version? If not please add a comment where the version is defined to avoid such regressions in the future.
