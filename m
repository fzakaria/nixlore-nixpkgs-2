From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osl: fix build by overriding llvm-as path
Date: Fri, 24 Sep 2021 16:25:37 +0000
Message-ID: <138454.rc715749459@nixpkgs.nixlore.dev>
In-Reply-To: <138454.patch.33a6220244cf@nixpkgs.nixlore.dev>
References: <138454@nixpkgs.nixlore.dev> <138454.patch.33a6220244cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138454#discussion_r715749459
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/osl/default.nix b/pkgs/development/compilers/osl/default.nix
> @@ -17,7 +17,15 @@ in clangStdenv.mkDerivation rec {
> [...]
> +  cmakeFlags = [
> +    "-DUSE_BOOST_WAVE=ON"
> +    "-DENABLERTTI=ON"
> +
> +    # Build system implies llvm-config and llvm-as are in the same directory.
> +    # Override defaults.
> +    "-DLLVM_DIRECTORY=${llvm}"
> +    "-DLLVM_CONFIG=${llvm.dev}/bin/llvm-config"

N.B. that we need to use llvm-config-native when cross-compiling (yuck!)
I'd say no need to do this for now, until we have an instance of someone actually wanting to cross-compile osl.
