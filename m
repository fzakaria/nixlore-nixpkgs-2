From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Tue, 08 Aug 2023 18:18:38 +0000
Message-ID: <246577.rc1287494714@nixpkgs.nixlore.dev>
In-Reply-To: <246577.rc1287418281@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev> <246577.rc1287418281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#discussion_r1287494714
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/libunwind/default.nix b/pkgs/development/compilers/llvm/16/libunwind/default.nix
> @@ -40,6 +40,11 @@ stdenv.mkDerivation rec {
>      cd ../runtimes
>    '';
>  
> +  postInstall = lib.optionalString (enableShared) ''
> +    # libcxxabi wants to link to libunwind_shared.so (?).
> +    ln -s $out/lib/libunwind.so $out/lib/libunwind_shared.so
> +  '';
> +

Condition now reads:
```nix
postInstall = lib.optionalString (enableShared && !stdenv.hostPlatform.isDarwin) ''
```
