From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guile-modules: clean up various packages and add tests
Date: Mon, 05 Sep 2022 02:15:08 +0000
Message-ID: <189421.rc962427164@nixpkgs.nixlore.dev>
In-Reply-To: <189421.rc962313459@nixpkgs.nixlore.dev>
References: <189421@nixpkgs.nixlore.dev> <189421.rc962313459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189421#discussion_r962427164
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

`doCheck` doesn't default to true (I also checked `pkgs/stdenv/generic/make-derivation.nix` just to be sure). I also built the package both with `doCheck` absent and set to `true`. This part of the build log shouldn't appear without `doCheck`.

```
running tests
check flags: SHELL=/nix/store/1b9p07z77phvv2hf6gm9f28syp39f1ag-bash-5.1-p16/bin/bash GUILE_AUTO_COMPILE=0 VERBOSE=y check
make  check-TESTS
make[1]: Entering directory '/build/source'
make[2]: Entering directory '/build/source'
PASS: tests/base16.scm
PASS: tests/base64.scm
PASS: tests/hash.scm
PASS: tests/hmac.scm
PASS: tests/mac.scm
PASS: tests/pk-crypto.scm
============================================================================
Testsuite summary for Guile-Gcrypt 0.3.0
============================================================================
# TOTAL: 67
# PASS:  67
# SKIP:  0
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0
============================================================================
```
