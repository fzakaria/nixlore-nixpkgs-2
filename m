From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: migrate to gcc12Stdenv
Date: Sun, 15 Jan 2023 22:33:29 +0000
Message-ID: <210979.rc1070703506@nixpkgs.nixlore.dev>
In-Reply-To: <210979.patch.cd3c3d9601d9@nixpkgs.nixlore.dev>
References: <210979@nixpkgs.nixlore.dev> <210979.patch.cd3c3d9601d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210979#discussion_r1070703506
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
> @@ -93,7 +93,9 @@ stdenv.mkDerivation rec {
>    ];
>  
>    # error: argument unused during compilation: '-pie' [-Werror,-Wunused-command-line-argument]
> -  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isMusl "-Wno-unused-command-line-argument";
> +  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isMusl "-Wno-unused-command-line-argument"
> +    # https://github.com/NixOS/nixpkgs/issues/201254
> +    + lib.optionalString (stdenv.isLinux && stdenv.isAarch64 && stdenv.cc.isGNU) "-lgcc";

Should not there be a space or is musl orthogonal to GNU?
