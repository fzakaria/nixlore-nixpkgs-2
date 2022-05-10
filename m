From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.23.0
Date: Tue, 10 May 2022 17:38:35 +0000
Message-ID: <157129.rc869517991@nixpkgs.nixlore.dev>
In-Reply-To: <157129.rc868471871@nixpkgs.nixlore.dev>
References: <157129@nixpkgs.nixlore.dev> <157129.rc868471871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157129#discussion_r869517991
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -1,64 +1,129 @@
> [...]
> +  tags = [ "llvm${llvmMajor}" ];
> +  allowGoReference = true;
>  
> -  prePatch = ''
> -    sed -i s/', "-nostdlibinc"'// builder/builtins.go
> -    sed -i s/'"-nostdlibinc", '// compileopts/config.go builder/picolibc.go
> -  '';
> +  # only strip the compiler

Makefile pre-compiles `picolibc` and `compiler-rt` for ARM CPU's which we probably don't want to strip. They are installed at `$out/share/tinygo/pkg/*`.
