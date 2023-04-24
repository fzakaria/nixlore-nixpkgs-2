From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Mon, 24 Apr 2023 09:34:16 +0000
Message-ID: <227914.rc1175027716@nixpkgs.nixlore.dev>
In-Reply-To: <227914.patch.d0594d2f4230@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.patch.d0594d2f4230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1175027716
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trusting-trust/mes/default.nix b/pkgs/os-specific/linux/trusting-trust/mes/default.nix
> @@ -0,0 +1,297 @@
> [...]
> +    cp crt1.s ''${MES_PREFIX}/lib/x86-mes/
> +
> +    # Link everything into new mes executable
> +    ''${out}/bin/mes-m2 -e main ''${out}/bin/mescc.scm -- --base-address 0x08048000 -L ''${MES_PREFIX}/lib -nostdlib -o ''${out}/bin/mes -L . crt1.o builtins.o cc.o core.o display.o eval-apply.o gc.o globals.o hash.o lib.o math.o mes.o module.o posix.o reader.o stack.o string.o struct.o symbol.o vector.o -lc -lmescc
> +  '';
> +}) // {
> +  mesPrefix = "/share/mes-${version}";
> +}

Would be good if derivations for packages like this had the standard meta attributes.  A way to express the license in particular is important.  AIUI the license checking code is currently part of `mkDerivation`, so might need to be factored out.
