From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: bootstrap riscv64-linux (Step 1)
Date: Wed, 31 Mar 2021 17:42:57 +0000
Message-ID: <115406.rc605097508@nixpkgs.nixlore.dev>
In-Reply-To: <115406.rc603764136@nixpkgs.nixlore.dev>
References: <115406@nixpkgs.nixlore.dev> <115406.rc603764136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115406#discussion_r605097508
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
> @@ -15,6 +15,9 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ perl help2man m4 ];
>    propagatedBuildInputs = [ m4 ];
>  
> +  # FIXME: Configure script is too old (2015) to be able to guess RiscV platform.
> +  configureFlags = lib.optional stdenv.buildPlatform.isRiscV "--build=${stdenv.buildPlatform.config}";

Great!
