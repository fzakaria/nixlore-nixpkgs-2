From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimacy: init at 0.6.2
Date: Tue, 24 Jan 2023 08:06:56 +0000
Message-ID: <212255.rc1084919144@nixpkgs.nixlore.dev>
In-Reply-To: <212255.patch.22c85eab53fa@nixpkgs.nixlore.dev>
References: <212255@nixpkgs.nixlore.dev> <212255.patch.22c85eab53fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212255#discussion_r1084919144
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/minimacy/default.nix b/pkgs/development/compilers/minimacy/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  NIX_CFLAGS_COMPILE = "-Wno-unused-result";
> +
> +  patchPhase = lib.optional stdenv.isDarwin
> +    ''
> +      substituteInPlace ./macos/cmdline/makefile \
> +        --replace gcc cc

`$(CC)` is more proper, as for cross compilation scenarios, the compiler could be prefixed with the target name resulting in something like `riscv64-unknown-gnu-gcc`
