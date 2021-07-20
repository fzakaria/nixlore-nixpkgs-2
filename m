From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] llvmPackages_11.libclc: 2019-06-09 -> 11.0.1
Date: Tue, 20 Jul 2021 09:22:26 +0000
Message-ID: <111065.rc672956283@nixpkgs.nixlore.dev>
In-Reply-To: <111065.patch.8da875beee4a@nixpkgs.nixlore.dev>
References: <111065@nixpkgs.nixlore.dev> <111065.patch.8da875beee4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111065#discussion_r672956283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libclc/default.nix b/pkgs/development/libraries/libclc/default.nix
> @@ -1,34 +1,33 @@
> [...]
> -
> -  configurePhase = ''
> -    ${python3.interpreter} ./configure.py --prefix=$out
> +    substituteInPlace \
> +      CMakeLists.txt \
> +      --replace \
> +        'find_program( LLVM_CLANG clang PATHS ''${LLVM_BINDIR} NO_DEFAULT_PATH )' \
> +        'find_program( LLVM_CLANG clang PATHS "${clang-unwrapped}/bin" NO_DEFAULT_PATH )'

```suggestion
    substituteInPlace CMakeLists.txt \
      --replace 'find_program( LLVM_CLANG clang PATHS ''${LLVM_BINDIR} NO_DEFAULT_PATH )' \
                'find_program( LLVM_CLANG clang PATHS "${clang-unwrapped}/bin" NO_DEFAULT_PATH )'
```
