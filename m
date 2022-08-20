From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: 2.4.6 -> 2.4.7
Date: Sat, 20 Aug 2022 08:28:10 +0000
Message-ID: <167071.rc950668333@nixpkgs.nixlore.dev>
In-Reply-To: <167071.patch.dfb616bf5ee3@nixpkgs.nixlore.dev>
References: <167071@nixpkgs.nixlore.dev> <167071.patch.dfb616bf5ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167071#discussion_r950668333
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
> @@ -34,10 +34,18 @@ stdenv.mkDerivation rec {
> [...]
> +  '' +
> +  # libtool commit da2e352735722917bf0786284411262195a6a3f6 changed
> +  # the shebang from `/bin/sh` (which is a special sandbox exception)
> +  # to `/usr/bin/env sh`, meaning that we now need to patch shebangs
> +  # in libtoolize and ltmain.sh since `dontPatchShebangs` is set:
> +  ''
> +    substituteInPlace libtoolize.in       --replace '#! /usr/bin/env sh' '#!${runtimeShell}'
> +    substituteInPlace build-aux/ltmain.in --replace '#! /usr/bin/env sh' '#!${runtimeShell}'

`substituteInPlace build-aux/ltmain.in --replace '#! /usr/bin/env sh' '#!${runtimeShell}'` now leaks out `/nix/store` paths into tarballs generated under nixpkgs. `build-aux/ltmain.sh` gets packaged as part of `make dist` in `libtool-aware` projects. Encountered it today on `ski`. Executable reproducer:

```
$ git clone https://github.com/trofi/ski && cd ski
$ git checkout v1.4.0
$ nix-shell --pure -p autoconf -p lzip -p automake -p libtool -p pkg-config -p libelf -p ncurses -p gperf -p bison -p flex
$$ ./autogen.sh && ./configure && make dist
$$ tar xf ski-1.4.0.tar.xz
$$ fgrep -R  nix/store ski-1.4.0/
ski-1.4.0/build-aux/ltmain.sh:#!/nix/store/3j918i1nbwhby0y38bn2r438rjhh8f4d-bash-5.1-p16/bin/bash
```

Note how `ski-1.4.0/build-aux/ltmain.sh` embeds the path to `/nix/store`.
