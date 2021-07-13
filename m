From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] spirv-llvm-translator: 8.0.1 -> 12.0.0
Date: Tue, 13 Jul 2021 21:47:52 +0000
Message-ID: <130127.rc669133121@nixpkgs.nixlore.dev>
In-Reply-To: <130127.patch.41f1ab2ca53e@nixpkgs.nixlore.dev>
References: <130127@nixpkgs.nixlore.dev> <130127.patch.41f1ab2ca53e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130127#discussion_r669133121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/spirv-llvm-translator/default.nix b/pkgs/development/compilers/spirv-llvm-translator/default.nix
> @@ -1,33 +1,39 @@
> [...]
>  
> -  cmakeFlags = [ "-DLLVM_INCLUDE_TESTS=ON" ];
> +  cmakeFlags = [
> +    "-DLLVM_INCLUDE_TESTS=ON"
> +    "-DLLVM_EXTERNAL_LIT=${lit}/bin/lit"
> +  ];
> +  # also make `llvm-spirv`
> +  postBuild = "make llvm-spirv";

```suggestion
  postBuild = ''
    make llvm-spirv
  '';
```
