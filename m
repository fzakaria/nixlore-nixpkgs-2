From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Fri, 27 Jan 2023 20:15:03 +0000
Message-ID: <194634.rc1089389188@nixpkgs.nixlore.dev>
In-Reply-To: <194634.patch.386aba311517@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.patch.386aba311517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r1089389188
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/libcxx/default.nix b/pkgs/development/compilers/llvm/15/libcxx/default.nix
> @@ -63,8 +66,8 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [
>      "-DLLVM_ENABLE_RUNTIMES=libcxx"
> -    "-DLIBCXX_CXX_ABI=${if headersOnly then "none" else "system-libcxxabi"}"
> -  ] ++ lib.optional (!headersOnly) "-DLIBCXX_CXX_ABI_INCLUDE_PATHS=${libcxxabi.dev}/include/c++/v1"
> +    "-DLIBCXX_CXX_ABI=${if headersOnly then "none" else "system-${cxxabi.pname}"}"

It doesn't seem like `system-libcxxrt` is a [valid option](https://libcxx.llvm.org/BuildingLibcxx.html#cmdoption-arg-libcxx-cxx-abi-string) for `LIBCXX_CXX_ABI`; I'm going to change this to something like:
```nix
# See: https://libcxx.llvm.org/BuildingLibcxx.html#cmdoption-arg-libcxx-cxx-abi-string 
let libcxx_cxx_abi_opt = {
  "c++abi" = "system-libcxxabi";
  "cxxrt" = "libcxxrt";
}.${cxxabi.libName} or (throw "unknown cxxabi: ${cxxabi.libName} (${cxxabi.pname})");
in ...
```
