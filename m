From: "TilCreator" <TilCreator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] llvmPackages_11.libclc: 2019-06-09 -> 11.0.1
Date: Fri, 09 Apr 2021 07:34:16 +0000
Message-ID: <111065.rc610411086@nixpkgs.nixlore.dev>
In-Reply-To: <111065.rc598328748@nixpkgs.nixlore.dev>
References: <111065@nixpkgs.nixlore.dev> <111065.rc598328748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111065#discussion_r610411086
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libclc/default.nix b/pkgs/development/libraries/libclc/default.nix
> @@ -1,33 +1,30 @@
> [...]
>    postPatch = ''
> -    sed -i 's,llvm_clang =.*,llvm_clang = "${clang-unwrapped}/bin/clang",' configure.py
> -    sed -i 's,cxx_compiler =.*,cxx_compiler = "${clang}/bin/clang++",' configure.py
> -  '';
> -
> -  configurePhase = ''
> -    ${python.interpreter} ./configure.py --prefix=$out
> +    sed -i 's,find_program( LLVM_CLANG clang PATHS ''${LLVM_BINDIR} NO_DEFAULT_PATH ),find_program( LLVM_CLANG clang PATHS "${clang-unwrapped}/bin" NO_DEFAULT_PATH ),' CMakeLists.txt

I didn't know about `substituteInPlace`, I will use that. The `sed` command sadly has to be that long, because `LLVM_BINDIR` is used a lot in the Makefile, but only in this case is it used to find `clang` and not `llvm*`.
