From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guile-modules: clean up various packages and add tests
Date: Mon, 05 Sep 2022 02:07:38 +0000
Message-ID: <189421.rc962424917@nixpkgs.nixlore.dev>
In-Reply-To: <189421.rc962313459@nixpkgs.nixlore.dev>
References: <189421@nixpkgs.nixlore.dev> <189421.rc962313459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189421#discussion_r962424917
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-gcrypt/default.nix b/pkgs/development/guile-modules/guile-gcrypt/default.nix
> @@ -34,6 +29,8 @@ stdenv.mkDerivation rec {
>    propagatedBuildInputs = [
>      libgcrypt
>    ];
> +  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];

This is from [Guile's manual](https://www.gnu.org/software/guile/manual/html_node/Environment-Variables.html#Environment-Variables):

> This is a flag that can be used to tell Guile whether or not to compile Scheme source files automatically. Starting with Guile 2.0, Scheme source files will be compiled automatically, by default.
>
> If a compiled (.go) file corresponding to a .scm file is not found or is not newer than the .scm file, the .scm file will be compiled on the fly, and the resulting .go file stored away. An advisory note will be printed on the console.
>
> Compiled files will be stored in the directory `$XDG_CACHE_HOME/guile/ccache`, where XDG_CACHE_HOME defaults to the directory `$HOME/.cache`. This directory will be created if it does not already exist.

This will also fill the build logs with warnings like in the following code block if `GUILE_AUTO_COMPILE` is set:

```
building
build flags: SHELL=/nix/store/1b9p07z77phvv2hf6gm9f28syp39f1ag-bash-5.1-p16/bin/bash
Updating ./version.texi
  MAKEINFO guile-gcrypt.info
  GEN      gcrypt/base16.go
;;; note: auto-compilation is enabled, set GUILE_AUTO_COMPILE=0
;;;       or pass the --no-auto-compile argument to disable.
;;; compiling /nix/store/mzdhzaq8jk3an8zm12jxqr0zmqn9bfb6-guile-2.2.7/bin/guild
;;; WARNING: compilation of /nix/store/mzdhzaq8jk3an8zm12jxqr0zmqn9bfb6-guile-2.2.7/bin/guild failed:
;;; failed to create path for auto-compiled file "/nix/store/mzdhzaq8jk3an8zm12jxqr0zmqn9bfb6-guile-2.2.7/bin/guild"
wrote `gcrypt/base16.go'
  GEN      gcrypt/base64.go
;;; note: auto-compilation is enabled, set GUILE_AUTO_COMPILE=0
;;;       or pass the --no-auto-compile argument to disable.
;;; compiling /nix/store/mzdhzaq8jk3an8zm12jxqr0zmqn9bfb6-guile-2.2.7/bin/guild
;;; WARNING: compilation of /nix/store/mzdhzaq8jk3an8zm12jxqr0zmqn9bfb6-guile-2.2.7/bin/guild failed:
;;; failed to create path for auto-compiled file "/nix/store/mzdhzaq8jk3an8zm12jxqr0zmqn9bfb6-guile-2.2.7/bin/guild"
wrote `gcrypt/base64.go'
  GEN      gcrypt/common.go
;;; note: auto-compilation is enabled, set GUILE_AUTO_COMPILE=0
;;;       or pass the --no-auto-compile argument to disable.
;;; compiling /nix/store/mzdhzaq8jk3an8zm12jxqr0zmqn9bfb6-guile-2.2.7/bin/guild
;;; WARNING: compilation of /nix/store/mzdhzaq8jk3an8zm12jxqr0zmqn9bfb6-guile-2.2.7/bin/guild failed:
;;; failed to create path for auto-compiled file "/nix/store/mzdhzaq8jk3an8zm12jxqr0zmqn9bfb6-guile-2.2.7/bin/guild"
wrote `gcrypt/common.go'
```
