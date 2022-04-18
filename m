From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uasm: fix compilation on darwin; _7zz: cross-compilation fixes
Date: Mon, 18 Apr 2022 21:49:08 +0000
Message-ID: <169232.rc852438741@nixpkgs.nixlore.dev>
In-Reply-To: <169232.rc852434085@nixpkgs.nixlore.dev>
References: <169232@nixpkgs.nixlore.dev> <169232.rc852434085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169232#discussion_r852438741
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/uasm/default.nix b/pkgs/development/compilers/uasm/default.nix
> @@ -14,9 +14,23 @@ stdenv.mkDerivation rec {
> [...]
> -  makefile = "gccLinux64.mak";
> +  makefile =
> +    if stdenv.isDarwin then
> +      "ClangOSX64.mak"
> +    else
> +      "gccLinux64.mak";
> +
> +  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];

```
~/Projects/nixpkgs master
❯ nix build .\#pkgsCross.aarch64-multiplatform.uasm
error: builder for '/nix/store/jg130hrb4dnai8ndfwa49xknxi48v6cs-uasm-aarch64-unknown-linux-gnu-2.55.drv' failed with exit code 2;
       last 10 log lines:
       > make: *** Waiting for unfinished jobs....
       > make: *** [gccLinux64.mak:35: GccUnixR/apiemu.o] Error 127
       > /nix/store/fcd0m68c331j7nkdxvnnpb8ggwsaiqac-bash-5.1-p16/bin/bash: line 1: gcc: command not found
       > make: *** [gccLinux64.mak:35: GccUnixR/orgfixup.o] Error 127
       > /nix/store/fcd0m68c331j7nkdxvnnpb8ggwsaiqac-bash-5.1-p16/bin/bash: line 1: gcc: command not found
       > make: *** [gccLinux64.mak:35: GccUnixR/assemble.o] Error 127
       > /nix/store/fcd0m68c331j7nkdxvnnpb8ggwsaiqac-bash-5.1-p16/bin/bash: line 1: gcc: command not found
       > make: *** [gccLinux64.mak:35: GccUnixR/assume.o] Error 127
       > /nix/store/fcd0m68c331j7nkdxvnnpb8ggwsaiqac-bash-5.1-p16/bin/bash: line 1: gcc: command not found
       > make: *** [gccLinux64.mak:35: GccUnixR/atofloat.o] Error 127
       For full logs, run 'nix log /nix/store/jg130hrb4dnai8ndfwa49xknxi48v6cs-uasm-aarch64-unknown-linux-gnu-2.55.drv'.
```

So yeah, it didn't before. Nice bonus.
