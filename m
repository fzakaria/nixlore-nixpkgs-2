From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcetrail: fix
Date: Fri, 25 Jun 2021 08:06:13 +0000
Message-ID: <128054.rc658557582@nixpkgs.nixlore.dev>
In-Reply-To: <128054.patch.76e2eb2d742d@nixpkgs.nixlore.dev>
References: <128054@nixpkgs.nixlore.dev> <128054.patch.76e2eb2d742d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128054#discussion_r658557582
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sourcetrail/default.nix b/pkgs/development/tools/sourcetrail/default.nix
> @@ -120,7 +120,7 @@ in stdenv.mkDerivation rec {
>  
>      # Sourcetrail attempts to copy clang headers from the LLVM store path
>      substituteInPlace CMakeLists.txt \
> -      --replace "\''${LLVM_BINARY_DIR}" '${llvmPackages.clang-unwrapped}'
> +      --replace "\''${LLVM_BINARY_DIR}" '${llvmPackages.clang-unwrapped.lib}'

More future proof?

```suggestion
      --replace "\''${LLVM_BINARY_DIR}" '${lib.getLib llvmPackages.clang-unwrapped}'
```
