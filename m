From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: bootstrap riscv64-linux (Step 1)
Date: Wed, 31 Mar 2021 16:04:55 +0000
Message-ID: <115406.rc605028269@nixpkgs.nixlore.dev>
In-Reply-To: <115406.rc603764136@nixpkgs.nixlore.dev>
References: <115406@nixpkgs.nixlore.dev> <115406.rc603764136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115406#discussion_r605028269
X-GitHub-Login: oxalica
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

Adding `updateAutotoolsGnuConfigScriptsHook` for riscv to `bootstrap-stage2` fixes `libtool` and `bash`. I'll do a rebase later after rebuilding bootstrap seed.
