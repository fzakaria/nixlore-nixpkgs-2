From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/cc-wrapper: add libstdc++fs into default library path for clang
Date: Sat, 28 Jan 2023 07:49:44 +0000
Message-ID: <213021.rc1089675749@nixpkgs.nixlore.dev>
In-Reply-To: <213021.rc1089605178@nixpkgs.nixlore.dev>
References: <213021@nixpkgs.nixlore.dev> <213021.rc1089605178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213021#discussion_r1089675749
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -321,6 +321,11 @@ stdenv.mkDerivation {
>                        && !(stdenv.targetPlatform.useLLVM or false)
>                        && gccForLibs != null) ''
>        echo "--gcc-toolchain=${gccForLibs}" >> $out/nix-support/cc-cflags
> +
> +      # Pull in 'cc.out' target to get 'libstdc++fs.a'. It should be in
> +      # 'cc.lib'. But it's a gcc package bug.

> Unfortunately a ton of packages that have a $lib output are putting their .a files in $out.

From what I understand how library lookup works splitting `.a` and `.so` into different directories will effectively cause only one of them to be used as `ld` will use first found. I would expect most of the packages to put both together in a single directory.

> I think autotools even does this by default when you build both static and dynamic libraries (i.e. it doesn't use --libdir for the .a files). On my system, when scanning /nix/store/*-lib/ for .a files, the only hits are things that don't use autotools. Or it might be the way nixpkgs invokes ./configure.

My understanding is that `nixpkgs` tries hard not to build both if possible (`--enable-shared --disable-static` / `--disable-shared --enable-static`). `autotools` should put both into `--libdir`. Even `FHS` distributions rely a lot on `--libdir` correct handling to put 32-vs-64 bit code into a correct location to make `-m32`/`-m64` just work.

> Anyways, the problem affects a lot more than just gcc.

Sure. Though most programs don't implement the split between host/target libraries. For simpler programs it should be only a matter of fixing build system to put results into a correct directory (`--libdir` or equivalent). `gcc` case is slightly more complicated than that. Otherwise we would not need this huge driver-wrapper that incorrectly reimplements gcc's assumed library search.
