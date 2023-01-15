From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: migrate to gcc12Stdenv
Date: Sun, 15 Jan 2023 22:51:58 +0000
Message-ID: <210979.rc1070706837@nixpkgs.nixlore.dev>
In-Reply-To: <210979.rc1070703506@nixpkgs.nixlore.dev>
References: <210979@nixpkgs.nixlore.dev> <210979.rc1070703506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210979#discussion_r1070706837
X-GitHub-Login: wegank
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

The latter. And the flag also seems to be needed when building with musl + aarch64 + gcc, according to https://github.com/NixOS/nixpkgs/pull/193930#issuecomment-1264706849.
