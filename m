From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 02 Apr 2023 06:14:30 +0000
Message-ID: <209870.rc1155246446@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1130614895@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1130614895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1155246446
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/libgcc.nix b/pkgs/development/compilers/gcc/common/libgcc.nix
> @@ -0,0 +1,88 @@
> [...]
> +    # move `libgcc_s.so` into its own output, `$libgcc`
> +    + lib.optionalString enableLibGccOutput (''
> +      # move libgcc from lib to its own output (libgcc)
> +      mkdir -p $libgcc/lib
> +      mv    $lib/lib/libgcc_s.so      $libgcc/lib/
> +      mv    $lib/lib/libgcc_s.so.1    $libgcc/lib/
> +      ln -s $libgcc/lib/libgcc_s.so   $lib/lib/
> +      ln -s $libgcc/lib/libgcc_s.so.1 $lib/lib/

See https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1493235853

Resolving for now (deferred as https://github.com/NixOS/nixpkgs/issues/221525)
