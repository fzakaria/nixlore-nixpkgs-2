From: "yvan-sraka" <yvan-sraka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blst: init at 0.3.10
Date: Thu, 29 Jun 2023 09:31:12 +0000
Message-ID: <220486.rc1246380357@nixpkgs.nixlore.dev>
In-Reply-To: <220486.rc1244838267@nixpkgs.nixlore.dev>
References: <220486@nixpkgs.nixlore.dev> <220486.rc1244838267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220486#discussion_r1246380357
X-GitHub-Login: yvan-sraka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blst/default.nix b/pkgs/development/libraries/blst/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +stdenv.mkDerivation ( finalAttrs: {
> +  name = "blst-0.3.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "supranational";
> +    repo = "blst";
> +    rev = "03b5124029979755c752eec45f3c29674b558446";
> +    hash = "01m28xxmm1x7riwyax7v9rycwl5isi06h2b2hl4gxnnylkayisn5";

Really? I made the change I suggested and then everything works as expected:
```
yvan@X230 ~ % nix repl
Welcome to Nix 2.13.3. Type :? for help.

nix-repl> pkgs = import <nixpkgs> {} 

nix-repl> pkgs.libblst      
«derivation /nix/store/gb2i3jf25ir5d4v0z47s1jlpz9al32yw-blst-0.3.10.drv»

yvan@X230 ~ % nix-build /nix/store/gb2i3jf25ir5d4v0z47s1jlpz9al32yw-blst-0.3.10.drv
this derivation will be built:
  /nix/store/gb2i3jf25ir5d4v0z47s1jlpz9al32yw-blst-0.3.10.drv
these 2 paths will be fetched (0.44 MiB download, 3.33 MiB unpacked):
  /nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux
  /nix/store/ghxnazmksdqhwynzbkqikaa6bikla655-source
copying path '/nix/store/ghxnazmksdqhwynzbkqikaa6bikla655-source' from 'https://cache.zw3rk.com'...
copying path '/nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux' from 'https://cache.nixos.org'...
building '/nix/store/gb2i3jf25ir5d4v0z47s1jlpz9al32yw-blst-0.3.10.drv' on 'ssh://builder@x86_64-linux-2.zw3rk.com'...
copying path '/nix/store/wyzaa007anaxxhmrcbffm597v14n2mxs-linux-headers-6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/6g6d4la7xsizvr8qg91f56jiqx149iqq-binutils-2.40-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/45a55rzx3k794626g8adslzc6557gh0j-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/fhzz4yrdy17czwc9i4swhlpcp445inzb-binutils-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/pqnd39aq2sksad2zvswjcpkqdc7ig3f9-glibc-2.35-224-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wx4nsqbssywgx9zkabwgl9sxm5l61ni3-gcc-12.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/i2pdyabq6nrrnisbkma71h42fw6ha0y6-binutils-wrapper-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/bfbp3ypd9nm3fapz634gvvs738blrl0y-gcc-wrapper-12.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux' from 'https://cache.nixos.org'...
copying 0 paths...
unpacking sources
unpacking source archive /nix/store/ghxnazmksdqhwynzbkqikaa6bikla655-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
+ gcc -O -fno-builtin -fPIC -Wall -Wextra -Werror -D__ADX__ -mno-avx -c ./src/server.c
+ gcc -O -fno-builtin -fPIC -Wall -Wextra -Werror -D__ADX__ -mno-avx -c ./build/assembly.S
+ ar rc libblst.a assembly.o server.o
running tests
no Makefile or custom checkPhase, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/maryx6yj7lk392i1z1cxc9g3sqb8h75a-blst-0.3.10
checking for references to /build/ in /nix/store/maryx6yj7lk392i1z1cxc9g3sqb8h75a-blst-0.3.10...
patching script interpreter paths in /nix/store/maryx6yj7lk392i1z1cxc9g3sqb8h75a-blst-0.3.10
stripping (with command strip and flags -S) in  /nix/store/maryx6yj7lk392i1z1cxc9g3sqb8h75a-blst-0.3.10/lib
copying 1 paths...
copying path '/nix/store/maryx6yj7lk392i1z1cxc9g3sqb8h75a-blst-0.3.10' from 'ssh://builder@x86_64-linux-2.zw3rk.com'...
/nix/store/maryx6yj7lk392i1z1cxc9g3sqb8h75a-blst-0.3.10
```
