From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Tue, 22 Aug 2023 16:05:17 +0000
Message-ID: <246577.rc1301872324@nixpkgs.nixlore.dev>
In-Reply-To: <246577.patch.6ba1b5b0b3e5@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev> <246577.patch.6ba1b5b0b3e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#discussion_r1301872324
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/libcxx/default.nix b/pkgs/development/compilers/llvm/15/libcxx/default.nix
> @@ -75,8 +77,18 @@ stdenv.mkDerivation rec {
> [...]
> -    ++ lib.optionals stdenv.hostPlatform.isWasm [
> +    ++ lib.optionals (stdenv.hostPlatform.useLLVM or false) [
> +      "-DLIBCXX_USE_COMPILER_RT=ON"
> +      # (Backport fix from 16, which has LIBCXX_ADDITIONAL_LIBRARIES, but 15
> +      # does not appear to)
> +      # There's precedent for this in llvm-project/libcxx/cmake/caches.
> +      # In a monorepo build you might do the following in the libcxxabi build:
> +      #   -DLLVM_ENABLE_PROJECTS=libcxxabi;libunwinder

```suggestion
      #   -DLLVM_ENABLE_PROJECTS=libcxxabi;libunwind
```
