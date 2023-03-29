From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: enable debuginfod support
Date: Wed, 29 Mar 2023 18:41:06 +0000
Message-ID: <223240.rc1152347722@nixpkgs.nixlore.dev>
In-Reply-To: <223240.patch.b7bad825f747@nixpkgs.nixlore.dev>
References: <223240@nixpkgs.nixlore.dev> <223240.patch.b7bad825f747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223240#discussion_r1152347722
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
> @@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
>      sed -i s/run-backtrace-dwarf.sh//g tests/Makefile.in
>    '';
>  
> -  outputs = [ "bin" "dev" "out" "man" ];
> +  outputs = [ "bin" "dev" "out" "man" ] ++ lib.optional enableDebuginfod "libdebuginfod";

I would suggest it to move to existing `$bin`, not the new `$libdebuginfo`. `bin/debuginfod` depends on `libdebuginfo.so` anyways. There seems to be no reason to keep a new snowflake derivation output if nothing uses it.
