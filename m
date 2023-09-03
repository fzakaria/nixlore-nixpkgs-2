From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeStaticBinaries: Set -DCMAKE_SKIP_INSTALL_RPATH
Date: Sun, 03 Sep 2023 19:47:00 +0000
Message-ID: <253160.rc1314308212@nixpkgs.nixlore.dev>
In-Reply-To: <253160.rc1314307165@nixpkgs.nixlore.dev>
References: <253160@nixpkgs.nixlore.dev> <253160.rc1314307165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253160#discussion_r1314308212
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -60,12 +60,13 @@ rec {
> [...]
> -          ];
> +      else (mkDerivationSuper args).overrideAttrs (args: {
> +        NIX_CFLAGS_LINK = toString (args.NIX_CFLAGS_LINK or "") + " -static";
> +      } // lib.optionalAttrs (!(args.dontAddStaticConfigureFlags or false)) {
> +        configureFlags = (args.configureFlags or []) ++ [
> +          "--disable-shared" # brrr...
> +        ];
> +        cmakeFlags = (args.cmakeFlags or []) ++ ["-DCMAKE_SKIP_INSTALL_RPATH=On"];

`makeStaticLibraries` has it under `dontAddStaticConfigureFlags` too so keep it as is
