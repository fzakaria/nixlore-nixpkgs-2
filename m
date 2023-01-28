From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/cc-wrapper: add libstdc++fs into default library path for clang
Date: Sat, 28 Jan 2023 02:55:54 +0000
Message-ID: <213021.rc1089605178@nixpkgs.nixlore.dev>
In-Reply-To: <213021.patch.4763533cca53@nixpkgs.nixlore.dev>
References: <213021@nixpkgs.nixlore.dev> <213021.patch.4763533cca53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213021#discussion_r1089605178
X-GitHub-Login: ghost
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

I agree, libraries belong in `lib`.

Unfortunately a ton of packages that have a `$lib` output are putting their `.a` files in `$out`.  I think autotools even does this by default when you build both static and dynamic libraries (i.e. it doesn't use `--libdir` for the `.a` files).  On my system, when scanning `/nix/store/*-lib/` for `.a` files, the only hits are things that don't use autotools.  Or it might be the way nixpkgs invokes `./configure`.  Anyways, the problem affects a lot more than just `gcc`.

This should probably be fixed nixpkgs-wide in `setup.sh` someday.
