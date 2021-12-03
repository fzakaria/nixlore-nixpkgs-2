From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m17n_lib: fix m17n-db support
Date: Fri, 03 Dec 2021 11:28:55 +0000
Message-ID: <148418.rc761857241@nixpkgs.nixlore.dev>
In-Reply-To: <148418.patch.b5b74c914e13@nixpkgs.nixlore.dev>
References: <148418@nixpkgs.nixlore.dev> <148418.patch.b5b74c914e13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148418#discussion_r761857241
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/m17n-lib/default.nix b/pkgs/tools/inputmethods/m17n-lib/default.nix
> @@ -11,9 +11,11 @@ stdenv.mkDerivation rec {
> [...]
>    # reconf needed to sucesfully cross-compile
> -  nativeBuildInputs = [ autoreconfHook pkg-config ];
> -
> -  buildInputs = [ m17n_db ];
> +  nativeBuildInputs = [
> +    autoreconfHook pkg-config
> +    # requires m17n-db tool at build time
> +    m17n_db

The `m17n_db` package only contains architecture-independent files, even the `m17n-db` tool is a shell script.  So this shouldn't be an issue for cross-compilation.
