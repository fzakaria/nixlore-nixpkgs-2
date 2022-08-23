From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ldc: bump; dmd: bump, fix on Darwin, cleanup
Date: Tue, 23 Aug 2022 21:48:04 +0000
Message-ID: <185507.rc953137006@nixpkgs.nixlore.dev>
In-Reply-To: <185507.rc950886324@nixpkgs.nixlore.dev>
References: <185507@nixpkgs.nixlore.dev> <185507.rc950886324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185507#discussion_r953137006
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -109,98 +114,118 @@ stdenv.mkDerivation rec {
> [...]
> +  # Grep'd string changed with gdb 12
> +  + ''
>      substituteInPlace druntime/test/exceptions/Makefile \
>        --replace 'in D main (' 'in _Dmain ('
>    ''
>  
> +  # We're using gnused on all platforms
> +  + ''

I've restructured the `patchPhase` to move such comments into the shell code and shuffled around the blocks so unconditional & conditional code isn't needlessly interspersed. I hope this is better now.
