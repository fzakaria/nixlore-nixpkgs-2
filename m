From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: enable debuginfod support
Date: Thu, 30 Mar 2023 20:27:00 +0000
Message-ID: <223240.rc1153754087@nixpkgs.nixlore.dev>
In-Reply-To: <223240.rc1152347722@nixpkgs.nixlore.dev>
References: <223240@nixpkgs.nixlore.dev> <223240.rc1152347722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223240#discussion_r1153754087
X-GitHub-Login: symphorien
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

most debug tools (gdb, perf, ...) depend on libdebuginfod.so but not on debuginfod itself (the lib is a client while debuginfod is a server implem), so moving debuginfod to $bin seems wasteful from a closure size point of view.
