From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.password: Test failure
Date: Tue, 07 Jul 2020 01:55:18 +0000
Message-ID: <92505.c654552419@nixpkgs.nixlore.dev>
In-Reply-To: <92505@nixpkgs.nixlore.dev>
References: <92505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92505#issuecomment-654552419
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the relevant part of the log from Hydra:

```
Preprocessing test suite 'doctests' for password-2.0.1.1..
Building test suite 'doctests' for password-2.0.1.1..
[1 of 2] Compiling Build_doctests   ( dist/build/doctests/autogen/Build_doctests.hs, dist/build/doctests/doctests-tmp/Build_doctests.o )
[2 of 2] Compiling Main             ( test/doctest/doctest.hs, dist/build/doctests/doctests-tmp/Main.o )
Linking dist/build/doctests/doctests ...
Preprocessing test suite 'password-tasty' for password-2.0.1.1..
Building test suite 'password-tasty' for password-2.0.1.1..
[1 of 7] Compiling Internal         ( test/tasty/Internal.hs, dist/build/password-tasty/password-tasty-tmp/Internal.o )
[2 of 7] Compiling Bcrypt           ( test/tasty/Bcrypt.hs, dist/build/password-tasty/password-tasty-tmp/Bcrypt.o )
[3 of 7] Compiling Argon2           ( test/tasty/Argon2.hs, dist/build/password-tasty/password-tasty-tmp/Argon2.o )
[4 of 7] Compiling PBKDF2           ( test/tasty/PBKDF2.hs, dist/build/password-tasty/password-tasty-tmp/PBKDF2.o )
[5 of 7] Compiling Paths_password   ( dist/build/password-tasty/autogen/Paths_password.hs, dist/build/password-tasty/password-tasty-tmp/Paths_password.o )
[6 of 7] Compiling Scrypt           ( test/tasty/Scrypt.hs, dist/build/password-tasty/password-tasty-tmp/Scrypt.o )
[7 of 7] Compiling Main             ( test/tasty/Spec.hs, dist/build/password-tasty/password-tasty-tmp/Main.o )
Linking dist/build/password-tasty/password-tasty ...
running tests
Running 2 test suites...
Test suite doctests: RUNNING...
doctests: user error (Language.Haskell.GhciWrapper.close: Interpreter exited with an error (ExitFailure (-4)))
Test suite doctests: FAIL
```

The line in question is `doctests: user error (Language.Haskell.GhciWrapper.close: Interpreter exited with an error (ExitFailure (-4)))`.

However, when I build this locally on my machine, it succeeds:

```console
$ git checkout haskell-updates
$ git rev-parse HEAD
e5f219a36105b87d2fb5a517a814081d2edaecfe
$ nix-build -A haskellPackages.password
these derivations will be built:
  /nix/store/khkf0pspd4immcakgd01mnv532jk6f2v-password-2.0.1.1.drv
building '/nix/store/khkf0pspd4immcakgd01mnv532jk6f2v-password-2.0.1.1.drv'...
...
/nix/store/8xfs001dnkrrnq6yp7c409x0ny11wb85-password-2.0.1.1
```

It looks like `password` is able to be built by Hydra in the current `master` (7403a9909).

My guess is that this is just a temporary Hydra-related problem.  Although, I'd be fine with disabling the tests for `password` if this seems like it occurs frequently.
