From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] llvmPackages*.libllvm: drop outputs.patch for llvm-config.patch
Date: Sat, 01 Jan 2022 18:13:18 +0000
Message-ID: <152944.rc777127466@nixpkgs.nixlore.dev>
In-Reply-To: <152944.patch.e10edcc27810@nixpkgs.nixlore.dev>
References: <152944@nixpkgs.nixlore.dev> <152944.patch.e10edcc27810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152944#discussion_r777127466
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/llvm/default.nix b/pkgs/development/compilers/llvm/10/llvm/default.nix
> @@ -167,7 +162,18 @@ in stdenv.mkDerivation (rec {
> [...]
> +        # will choose them for us, leading to wrong results in llvm-config-native
> +        nativeInstallFlags = [
> +          "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
> +          "-DCMAKE_INSTALL_BINDIR=${placeholder "bin"}/bin"
> +          "-DCMAKE_INSTALL_INCLUDEDIR=${placeholder "dev"}/include"
> +          "-DCMAKE_INSTALL_LIBDIR=${placeholder "lib"}/lib"
> +          "-DCMAKE_INSTALL_LIBEXECDIR=${placeholder "lib"}/libexec"
> +          "-DLLVM_INSTALL_CMAKE_DIR=${placeholder "dev"}/lib/cmake/llvm/"

I will aim to make this one not necessary to fix soon :)
