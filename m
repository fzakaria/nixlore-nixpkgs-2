From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_latest: 11 -> 12
Date: Wed, 17 Mar 2021 20:59:41 +0000
Message-ID: <116646.rc596378354@nixpkgs.nixlore.dev>
In-Reply-To: <116646.r614779117@nixpkgs.nixlore.dev>
References: <116646@nixpkgs.nixlore.dev> <116646.r614779117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116646#discussion_r596378354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/12/llvm.nix b/pkgs/development/compilers/llvm/12/llvm.nix
> @@ -0,0 +1,188 @@
> [...]
> +    "-DCAN_TARGET_i386=false"
> +  ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> +    "-DCMAKE_CROSSCOMPILING=True"
> +    "-DLLVM_TABLEGEN=${buildPackages.llvm_12}/bin/llvm-tblgen"
> +  ];
> +
> +  postBuild = ''
> +    rm -fR $out

```suggestion
    rm -R $out
```
