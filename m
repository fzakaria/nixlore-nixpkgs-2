From: "TilCreator" <TilCreator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] llvmPackages_11.libclc: 2019-06-09 -> 11.0.1
Date: Mon, 22 Mar 2021 12:35:28 +0000
Message-ID: <111065.rc598674145@nixpkgs.nixlore.dev>
In-Reply-To: <111065.rc598328748@nixpkgs.nixlore.dev>
References: <111065@nixpkgs.nixlore.dev> <111065.rc598328748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111065#discussion_r598674145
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

Ah, I found the reason I didn't use a patch here again: The cmake file searches for llvm clang in the same path as the other llvm stuff, but on Nix that is in different paths. Easiest solution was to replace the path where llvm clang is searched with `"${clang-unwrapped}/bin"`, sadly that is obviously dynamic.
I could patch the cmake file to accept an env var or similar, but that still feels meh.

How should I handle this? (I personally would just keep it this way)
