From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: fix build on darwin
Date: Fri, 14 Oct 2022 16:08:23 +0000
Message-ID: <195998.rc995920703@nixpkgs.nixlore.dev>
In-Reply-To: <195998.patch.acd30963e8db@nixpkgs.nixlore.dev>
References: <195998@nixpkgs.nixlore.dev> <195998.patch.acd30963e8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195998#discussion_r995920703
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
> @@ -92,8 +92,13 @@ stdenv.mkDerivation rec {
>      "-D_b_symbolic_functions=false"
>    ];
>  
> -  # error: argument unused during compilation: '-pie' [-Werror,-Wunused-command-line-argument]
> -  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isMusl "-Wno-unused-command-line-argument";
> +  NIX_CFLAGS_COMPILE = lib.optionals stdenv.hostPlatform.isMusl [

This variable should be a string, see https://github.com/NixOS/nixpkgs/pull/72074
