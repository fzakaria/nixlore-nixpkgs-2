From: "Chobbes" <Chobbes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.QuickChick: Fix QuickChick command in Coq
Date: Sun, 27 Mar 2022 13:55:25 +0000
Message-ID: <164664.c1079936954@nixpkgs.nixlore.dev>
In-Reply-To: <164664@nixpkgs.nixlore.dev>
References: <164664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164664#issuecomment-1079936954
X-GitHub-Login: Chobbes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a repository that reproduces the issue:

https://github.com/Chobbes/nix-quickchick-test

The `Test.v` file contains a trivial QuickChick test:

```
Require Import QuickChick.QuickChick.

QuickChick true.
```

When you do `nix develop ".#brokenQC" -i` and run `make clean && make` you get the following error:

```
bash-5.1$ make clean && make 
rm -f Test.vo
rm -f Test.vok
rm -f Test.vos
rm -f Test.glob
coqc Test.v
Warning: Cannot determine user home directory, using '.' .
Warning: Cannot determine user home directory, using '.' .
Warning: Cannot determine user home directory, using '.' .
Warning: Cannot determine user home directory, using '.' .
Warning: Cannot determine user home directory, using '.' .
QuickChecking true
/bin/sh: line 1: tput: command not found
+ /bin/ocamlopt.opt unix.cmxa QuickChick7e0c86.cmx -o QuickChick7e0c86.native
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: /usr/lib/ocaml/libasmrun.a(unix.n.o): in function `caml_dlopen':
(.text.caml_dlopen+0x14): undefined reference to `dlopen'
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: /usr/lib/ocaml/libasmrun.a(unix.n.o): in function `caml_dlclose':
(.text.caml_dlclose+0x6): undefined reference to `dlclose'
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: /usr/lib/ocaml/libasmrun.a(unix.n.o): in function `caml_dlsym':
(.text.caml_dlsym+0x6): undefined reference to `dlsym'
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: /usr/lib/ocaml/libasmrun.a(unix.n.o): in function `caml_globalsym':
(.text.caml_globalsym+0xb): undefined reference to `dlsym'
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: /usr/lib/ocaml/libasmrun.a(unix.n.o): in function `caml_dlerror':
(.text.caml_dlerror+0x6): undefined reference to `dlerror'
collect2: error: ld returned 1 exit status
File "caml_startup", line 1:
Error: Error during linking (exit code 1)
Command exited with code 2.
Compilation unsuccessful after building 5 targets (0 cached) in 00:00:00.
File "./Test.v", line 3, characters 0-16:
Error: Could not compile test program


make: *** [Makefile:4: Test.vo] Error 1
```

QuickChick works by extracting the Coq program to ocaml within a test harness, and then using `ocamlbuild` to create an executable to run the test cases. Without the `-use-ocamlfind` flag `ocamlbuild` is unable to find libraries in the nix store, and as a result cannot build the test program, so the `QuickChick` command in `Test.v` fails.

You want to be able to use `QuickChick` in your development environment to write and execute tests, so it's unfortunate that this functionality is broken in the dev shell in nix :(. This also means that you cannot run QuickChick tests within Proof General (or CoqIDE or whatever).

Alternatively, if you run `nix develop ".#fixedQC" -i`, which uses a patched version of QC the command succeeds and the tests pass:

```
bash-5.1$ make clean && make
rm -f Test.vo
rm -f Test.vok
rm -f Test.vos
rm -f Test.glob
coqc Test.v
Warning: Cannot determine user home directory, using '.' .
Warning: Cannot determine user home directory, using '.' .
Warning: Cannot determine user home directory, using '.' .
Warning: Cannot determine user home directory, using '.' .
Warning: Cannot determine user home directory, using '.' .
QuickChecking true
/bin/sh: line 1: tput: command not found
Finished, 5 targets (0 cached) in 00:00:00.
+++ Passed 10000 tests (0 discards)
```

(Don't worry about the silly `tput` error, it's just for prettier printing I believe)

This is why I believe this should be patched --- QuickChick is not usable for development without this.

However, I have just noticed that `nix build ".#brokenQC"` seems to work. I do not have any idea why that would build just fine when it doesn't work with `nix develop`... Any ideas?

I'll talk to the QC devs and point them to this issue. I didn't want to change QC proper because I wasn't sure if `-use-ocamlfind` would impact anything else. QuickChick works when installed normally with opam.

Though, it does seem like `ocamlbuild` expects `-use-ocamlfind` to be used often:

https://github.com/ocaml/ocamlbuild/blob/master/manual/manual.adoc#17-findlib-based-packages

> 
Because of the popularity of Findlib you can expect to always invoke ocamlbuild with the -use-ocamlfind option. We will probably enable -use-ocamlfind by default in future versions of OCamlbuild, but in the meantime feel free to define a shell alias for convenience.
