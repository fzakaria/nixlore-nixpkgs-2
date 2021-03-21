From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] llvmPackages_11.libclc: 2019-06-09 -> 11.0.1
Date: Sun, 21 Mar 2021 19:52:28 +0000
Message-ID: <111065.rc598328748@nixpkgs.nixlore.dev>
In-Reply-To: <111065.patch.8da875beee4a@nixpkgs.nixlore.dev>
References: <111065@nixpkgs.nixlore.dev> <111065.patch.8da875beee4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111065#discussion_r598328748
X-GitHub-Login: SuperSandro2000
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

Can we use a patch instead?
