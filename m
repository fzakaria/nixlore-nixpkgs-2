From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] llvmPackages_11.libclc: 2019-06-09 -> 11.0.1
Date: Mon, 12 Apr 2021 14:39:53 +0000
Message-ID: <111065.rc611689671@nixpkgs.nixlore.dev>
In-Reply-To: <111065.patch.8da875beee4a@nixpkgs.nixlore.dev>
References: <111065@nixpkgs.nixlore.dev> <111065.patch.8da875beee4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111065#discussion_r611689671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libclc/default.nix b/pkgs/development/libraries/libclc/default.nix
> @@ -1,34 +1,30 @@
> [...]
> -
> -  configurePhase = ''
> -    ${python3.interpreter} ./configure.py --prefix=$out
> +    sed -i 's,find_program( LLVM_CLANG clang PATHS ''${LLVM_BINDIR} NO_DEFAULT_PATH ),find_program( LLVM_CLANG clang PATHS "${clang-unwrapped}/bin" NO_DEFAULT_PATH ),' CMakeLists.txt
>    '';
>  
> +  nativeBuildInputs = [ cmake ninja ];
> +  buildInputs = [ llvm clang clang-unwrapped python3 ];

llvm and python3 where nativeBuildInputs before. Are they run while we build this package? If so they should be moved back. Also clang and clang-unwrapped shouldn't be both required.
