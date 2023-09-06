From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages.libcxxabi: dedupe `wasm.patch`
Date: Wed, 06 Sep 2023 16:17:28 +0000
Message-ID: <253573.rc1317533794@nixpkgs.nixlore.dev>
In-Reply-To: <253573.patch.079fa2f075d5@nixpkgs.nixlore.dev>
References: <253573@nixpkgs.nixlore.dev> <253573.patch.079fa2f075d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253573#discussion_r1317533794
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/compiler-rt/default.nix b/pkgs/development/compilers/llvm/10/compiler-rt/default.nix
> @@ -55,7 +55,7 @@ stdenv.mkDerivation {
>    outputs = [ "out" "dev" ];
>  
>    patches = [
> -    ./codesign.patch # Revert compiler-rt commit that makes codesign mandatory
> +    ../../common/compiler-rt/7-12-codesign.patch # Revert compiler-rt commit that makes codesign mandatory

The rebuilds are due to changing of the patch name.
