From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Sun, 30 Aug 2020 03:33:42 +0000
Message-ID: <94637.rc479716333@nixpkgs.nixlore.dev>
In-Reply-To: <94637.rc479659523@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev> <94637.rc479659523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#discussion_r479716333
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -67,18 +67,18 @@ in stdenv.mkDerivation {
> [...]
>      (lib.optionalString nativeComp (let
> -      libPath = lib.concatStringsSep ":" [
> -        "${lib.getLib libgccjit}/lib/gcc/${targetPlatform.config}/${libgccjit.version}"
> -        "${lib.getLib stdenv.cc.cc}/lib"
> -        "${lib.getLib stdenv.glibc}/lib"
> -      ];
> +      libPath = (lib.concatStringsSep " "
> +        (builtins.map (x: ''\"-L${x}\"'') [

Ah, it may depend on whether libgccjit recognizes that option as a "driver" option (vs. a "frontend" option I guess?) - the [manual warns](https://gcc.gnu.org/onlinedocs/jit/topics/contexts.html#c.gcc_jit_context_add_driver_option) that only options for the assembler or linker will be meaningful as "driver options". Definitely something to experiment with, though!
