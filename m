From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Tue, 10 Oct 2023 19:43:01 +0000
Message-ID: <251527.c1756113897@nixpkgs.nixlore.dev>
In-Reply-To: <251527@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#issuecomment-1756113897
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested this PR under MacOS (arm64) and managed to get it to work:
> 
>     * I needed to remove the GDB dependency (fairly trivial, just a few changes to default.nix). It would be nice if it could just be excluded on aarch64-darwin instead.
> 
>     * I needed a single line patch in TinyGo to get the smoke test to work.
> 
>     * I needed to remove build/release for some reason, not sure why? It works on Linux, so I don't know why it wouldn't work on macOS.
> 
> 
> Here is my current rather hacky patch, except for the single line TinyGo change:
> 
> ```diff
> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> index 507d21e204aa..34561d46991c 100644
> --- a/pkgs/development/compilers/tinygo/default.nix
> +++ b/pkgs/development/compilers/tinygo/default.nix
> @@ -15,7 +15,7 @@
>  , wasi-libc
>  , binaryen
>  , avrdude
> -, gdb
> +#, gdb
>  , openocd
>  , runCommand
>  , tinygoTests ? [ "smoketest" ]
> @@ -32,7 +32,7 @@ let
>      ln -s ${lib.getBin clang.cc}/bin/clang $out/clang-${llvmMajor}
>      ln -s ${lib.getBin lld}/bin/ld.lld $out/ld.lld-${llvmMajor}
>      ln -s ${lib.getBin lld}/bin/wasm-ld $out/wasm-ld-${llvmMajor}
> -    ln -s ${gdb}/bin/gdb $out/gdb-multiarch
> +    #ln -s $x{gdb}/bin/gdb $out/gdb-multiarch
>    '';
>  in
> 
> @@ -68,7 +69,7 @@ buildGoModule rec {
>      ++ lib.optionals stdenv.isDarwin [ zlib ncurses libffi libxml2 xar ];
> 
>    # can't get tests to run on darwin: fatal error: 'fcntl.h' file not found
> -  doCheck = (stdenv.buildPlatform.canExecute stdenv.hostPlatform) && stdenv.isLinux;
> +  doCheck = (stdenv.buildPlatform.canExecute stdenv.hostPlatform);# && stdenv.isLinux;
>    inherit tinygoTests;
> 
>    allowGoReference = true;
> @@ -126,7 +127,7 @@ buildGoModule rec {
>      mkdir -p build
>      mv $GOPATH/bin/tinygo build/tinygo
> 
> -    make gen-device
> +    make gen-device -j4
> 
>      export TINYGOROOT=$(pwd)
>    '';
> @@ -138,6 +139,7 @@ buildGoModule rec {
>    installPhase = ''
>      runHook preInstall
> 
> +    rm -rf build/release
>      make build/release
> 
>      wrapProgram $out/bin/tinygo \
> @@ -152,7 +154,7 @@ buildGoModule rec {
>      homepage = "https://tinygo.org/";
>      description = "Go compiler for small places";
>      # GDB upstream does not support ARM darwin
> -    badPlatforms = [ "aarch64-darwin" ];
> +    #badPlatforms = [ "aarch64-darwin" ];
>      license = licenses.bsd3;
>      maintainers = with maintainers; [ Madouura muscaln ];
>    };
> ```
> 
> I hope this is useful to get TinyGo supported on MacOS too.

thank you very much for your help, have a look though my changes, hopefully it builds :-)
