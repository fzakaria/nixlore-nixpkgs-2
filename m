From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_ocamlPackages.gen:_1.0_=E2=86=92_1.1?=
Date: Tue, 21 Mar 2023 15:56:32 +0000
Message-ID: <222345.c1478098403@nixpkgs.nixlore.dev>
In-Reply-To: <222345@nixpkgs.nixlore.dev>
References: <222345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222345#issuecomment-1478098403
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it supposed to build with ocaml 5.0?

I am getting the following:

```console
$ nix-build --option sandbox true -K -A ocaml-ng.ocamlPackages_latest.gen
this derivation will be built:
  /nix/store/y7zyzyyzp9gfi09s5jpd9r6v3g3zpc6a-ocaml5.0.0-gen-1.1.drv
building '/nix/store/y7zyzyyzp9gfi09s5jpd9r6v3g3zpc6a-ocaml5.0.0-gen-1.1.drv'...
unpacking sources
unpacking source archive /nix/store/3bviq3r9snsxz9mmah6b1pii87kn4i8d-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
running tests
File "/nix/store/vl7fvzpl45s7hqrf00j6r0594m5xjx4w-ocaml5.0.0-ounit2-2.2.6/lib/ocaml/5.0.0/site-lib/ounit2/dune-package", line 24, characters 16-21:
24 |  (requires unix bytes seq stdlib-shims)
                     ^^^^^
Error: Library "bytes" not found.
-> required by library "ounit2.advanced" in
   /nix/store/vl7fvzpl45s7hqrf00j6r0594m5xjx4w-ocaml5.0.0-ounit2-2.2.6/lib/ocaml/5.0.0/site-lib/ounit2/advanced
-> required by executable run_qtest in qtest/dune:9
-> required by _build/default/qtest/run_qtest.exe
-> required by alias qtest/runtest in qtest/dune:13
(cd _build/default/qtest && /nix/store/9qdfdlnzx4kgk5jqpim1xkrmp31bcraw-gnumake-4.4.1/bin/make qtest-gen)
sh: line 1: which: command not found
```
