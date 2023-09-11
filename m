From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Mon, 11 Sep 2023 04:33:48 +0000
Message-ID: <244062.rc1320983763@nixpkgs.nixlore.dev>
In-Reply-To: <244062@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1320983763
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bambu/default.nix b/pkgs/development/compilers/bambu/default.nix
> @@ -0,0 +1,257 @@
> [...]
> +            --set STRINGS_FOR_TARGET strings \
> +            --set STRIP_FOR_TARGET strip \
> +            --prefix HOST_PATH ":" ${i686gcc.bintools}/bin \
> +            --prefix HOST_PATH ":" ${i686gcc}/bin \
> +            --prefix PATH ":" ${i686gcc.bintools}/bin \
> +            --prefix PATH ":" ${i686gcc}/bin \
> +            --prefix NIX_LDFLAGS_FOR_TARGET " " "-L${llvmPackages.clang}/lib -L${llvmPackages.clang.cc.libllvm}/lib -L${pkgsi686Linux.buddy}/lib -L${libmpc}/lib -L${gmp}/lib -L${mpfr}/lib -L${boost}/lib -L${libxml2}/lib -L${xz}/lib -L${zlib}/lib -L${icu}/lib -L${suitesparse}/lib -L${mpfi}/lib -L${glpk}/lib  -L${i686gcc.cc}/lib" \
> +            --prefix NIX_CFLAGS_COMPILE_FOR_TARGET " " "-I${llvmPackages.clang.cc.dev}/include -I${llvmPackages.clang.cc.libllvm.dev}/include -I${pkgsi686Linux.buddy}/include -I${libmpc}/include -I${gmp.dev}/include -I${mpfr.dev}/include -I${boost.dev}/include -I${libxml2.dev}/include -I${xz.dev}/include -I${zlib.dev}/include -I${icu.dev}/include -I${suitesparse.dev}/include -I${mpfi}/include -I${glpk}/include -I${i686gcc.cc}/include"

Do them like this instead.

`lib.concatStringsSep " " (map (x: "-L${lib.getLib x}/lib") [ xz zlib ])`

`lib.concatStringsSep " " (map (x: "-I${lib.getDev x}/include") [ xz zlib ])`
