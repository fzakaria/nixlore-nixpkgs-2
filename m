From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Tue, 02 May 2023 14:40:22 +0000
Message-ID: <227914.rc1182649292@nixpkgs.nixlore.dev>
In-Reply-To: <227914.rc1182646432@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.rc1182646432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1182649292
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
> @@ -0,0 +1,280 @@
> [...]
> +    + "lib/linux/settimer.c lib/linux/setuid.c lib/linux/signal.c lib/linux/sigprogmask.c "
> +    # sylink.c already included above in libc_tcc_SOURCES
> +    # + "lib/linux/symlink.c"
> +  );
> +  mes_SOURCES = cc: lib.splitString " " (
> +    "src/builtins.c src/cc.c src/core.c src/display.c src/eval-apply.c src/gc.c "
> +    + "src/globals.c src/hash.c src/lib.c src/math.c src/mes.c src/module.c src/posix.c "
> +    + "src/reader.c src/stack.c src/string.c src/struct.c src/symbol.c src/vector.c");

Possibly, but I don't see it needing to be updated often enough that the effort would be less time 😁
