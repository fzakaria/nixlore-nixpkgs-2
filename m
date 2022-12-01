From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper-test: support cross compilers
Date: Thu, 01 Dec 2022 04:35:25 +0000
Message-ID: <163117.rc1036681598@nixpkgs.nixlore.dev>
In-Reply-To: <163117.rc1036275690@nixpkgs.nixlore.dev>
References: <163117@nixpkgs.nixlore.dev> <163117.rc1036275690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163117#discussion_r1036681598
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cc-wrapper/default.nix b/pkgs/test/cc-wrapper/default.nix
> @@ -17,36 +18,37 @@ in stdenv.mkDerivation {
> [...]
>  
>      ${lib.optionalString (!stdenv.isDarwin) ''
>        printf "checking whether compiler builds valid static C binaries... " >&2
>        $CC ${staticLibc} -static -o cc-static ${./cc-main.c}
> -      ./cc-static
> -      ${lib.optionalString (stdenv.cc.isGNU && lib.versionAtLeast (lib.getVersion stdenv.cc.name) "8.0.0") ''
> +      ${emulator} ./cc-static
> +      ${lib.optionalString (stdenv.cc.isGNU && (stdenv.hostPlatform.isx86 || stdenv.hostPlatform.isAarch64)

I can't recall why I did that, maybe it was failing on riscv.
