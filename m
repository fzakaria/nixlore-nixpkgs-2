From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: init at unstable-2022-07-20
Date: Mon, 25 Jul 2022 18:33:18 +0000
Message-ID: <182432.rc929182027@nixpkgs.nixlore.dev>
In-Reply-To: <182432.rc928272226@nixpkgs.nixlore.dev>
References: <182432@nixpkgs.nixlore.dev> <182432.rc928272226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182432#discussion_r929182027
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    description = "A browser using the SerenityOS LibWeb engine with a Qt GUI";
> +    homepage = "https://github.com/awesomekling/ladybird";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ fgaz ];
> +    # SerenityOS only works on x86, and can only be built on unix systems
> +    platforms = intersectLists platforms.unix (platforms.x86_64 ++ platforms.i686);
> +    # We use patchelf in preFixup
> +    broken = !gcc11Stdenv.isLinux;

Here's the error:

```
[487/2587] Linking CXX executable _deps/lagom-build/Tools/CodeGenerators/LibWeb/GenerateCSSTransformFunctions
FAILED: _deps/lagom-build/Tools/CodeGenerators/LibWeb/GenerateCSSTransformFunctions 
: && /nix/store/pa9hmkgsfwsl9rpmk37fqimi8h8spnqj-gcc-wrapper-11.3.0/bin/g++ -O3 -DNDEBUG  _deps/lagom-build/Tools/CodeGenerators/LibWeb/CMakeFiles/GenerateCSSTransformFunctions.dir/GenerateCSSTransformFunctions.cpp.o -o _deps/lagom-build/Tools/CodeGenerators/LibWeb/GenerateCSSTransformFunctions  -Wl,-rpath,/build/source/build/_deps/lagom-build::::::::::::::::::::::::::::::::::::::::::::::::::::::::::  _deps/lagom-build/liblagom-main.so.0.0.0  _deps/lagom-build/liblagom-core.so.0.0.0  -lcrypt && :
/nix/store/ld11fgq92p6bci267ywy55j9825sbi66-binutils-2.38/bin/ld: _deps/lagom-build/Tools/CodeGenerators/LibWeb/GenerateCSSTransformFunctions: hidden symbol `__aarch64_ldadd2_acq_rel' in /nix/store/ln8312k088kl7psd0jc33x7p2ja62lrw-gcc-11.3.0/lib/gcc/aarch64-unknown-linux-gnu/11.3.0/libgcc.a(ldadd_2_4.o) is referenced by DSO
/nix/store/ld11fgq92p6bci267ywy55j9825sbi66-binutils-2.38/bin/ld: final link failed: bad value
collect2: error: ld returned 1 exit status
```

Full log: 
[ladybird-aarch64-log.txt](https://github.com/NixOS/nixpkgs/files/9183932/ladybird-aarch64-log.txt)
