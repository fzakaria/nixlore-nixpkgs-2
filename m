From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocaml bytecode compilation issue with zarith and llvm
Date: Thu, 15 Apr 2021 11:51:10 +0000
Message-ID: <119532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119532
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A simple project with both zarith and llvm fails to link in a weird way.

**To Reproduce**
In a new directory:
* `dune`
```lisp
(executable
(modes byte)
(libraries zarith llvm)
 (name hello_world))
```
* `hello_world.ml`
```ocaml
let main () =
  let res = Z.(one = (gcd (of_int 119993) (of_int 12))) in
  Llvm.enable_pretty_stacktrace();
  Format.printf "Hello, world! %b\n" res
;;

let _ = main()
;;

```
* `shell.nix`
```
with import /home/symphorien/src/nixpkgs {};
ocamlPackages.buildDunePackage {
  pname="whatever";
  version="1";
  useDune2 = true;
  buildInputs = [ ocamlPackages.zarith ocamlPackages.llvm ];
}
```

Nixpkgs is revision 311ceed827f531f88f46222920cd1ebb2c101f73
Run `nix-shell --run 'dune build'`
```
      ocamlc hello_world.bc (exit 2)
(cd _build/default && /nix/store/5dz2lpr38bn87vcxsm4nkphvg5d158mz-ocaml-4.10.2/bin/ocamlc.opt -w @1..3@5..28@30..39@43@46..47@49..57@61..62-40 -strict-sequence -strict-formats -short-paths -keep-locs -g -o hello_world.bc /nix/store/0xkx9bq8cgs8k684jcj9hvvgpfspnc9i-ocaml4.10.2-zarith-1.12/lib/ocaml/4.10.2/site-lib/zarith/zarith.cma /nix/store/6lgllwxf3p96da1xs22y68igj5293v5y-ocaml-llvm-8.0.1/lib/ocaml/4.10.2/site-lib/llvm/llvm/llvm.cma .hello_world.eobjs/byte/dune__exe__Hello_world.cmo)
/nix/store/8xiqj7nkx1z0mxhda9pcl8fa51zmxqd1-binutils-2.35.1/bin/ld : ne peut trouver -lllvm
collect2: erreur: ld a retourné le statut de sortie 1
File "_none_", line 1:
Error: Error while building custom runtime system
```

I investigated a bit and came to the conclusion that a patch to llvm was needed:
```diff
diff --git a/pkgs/development/ocaml-modules/llvm/ccopt.patch b/pkgs/development/ocaml-modules/llvm/ccopt.patch
new file mode 100644
index 00000000000..5c0d6eb1689
--- /dev/null
+++ b/pkgs/development/ocaml-modules/llvm/ccopt.patch
@@ -0,0 +1,13 @@
+--- a/cmake/modules/AddOCaml.cmake	2021-04-15 09:40:37.715037672 +0200
++++ b/cmake/modules/AddOCaml.cmake	2021-04-15 09:42:08.186115727 +0200
+@@ -53,8 +53,8 @@
+   endif()
+ 
+   set(ocaml_flags "-lstdc++" "-ldopt" "-L${LLVM_LIBRARY_DIR}"
+-                  "-ccopt" "-L\\$CAMLORIGIN/../.."
+-                  "-ccopt" "-Wl,-rpath,\\$CAMLORIGIN/../.."
++                  "-ccopt" "-L\\$CAMLORIGIN"
++                  "-ccopt" "-Wl,-rpath,\\$CAMLORIGIN"
+                   ${ocaml_pkgs})
+ 
+   foreach( ocaml_dep ${ARG_OCAMLDEP} )
diff --git a/pkgs/development/ocaml-modules/llvm/default.nix b/pkgs/development/ocaml-modules/llvm/default.nix
index 34fe75a2943..bff0b749457 100644
--- a/pkgs/development/ocaml-modules/llvm/default.nix
+++ b/pkgs/development/ocaml-modules/llvm/default.nix
@@ -12,10 +12,14 @@ stdenv.mkDerivation {
   buildInputs = [ python ocaml findlib ctypes ];
   propagatedBuildInputs = [ llvm ];
 
-  patches = [ (fetchpatch {
-    url = "https://raw.githubusercontent.com/ocaml/opam-repository/2bdc193f5a9305ea93bf0f0dfc1fbc327c8b9306/packages/llvm/llvm.7.0.0/files/fix-shared.patch";
-    sha256 = "1p98j3b1vrryfn1xa7i50m6mmm4dyw5ldafq6kyh9sfmdihz4zsx";
-  })];
+  patches = [
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/ocaml/opam-repository/2bdc193f5a9305ea93bf0f0dfc1fbc327c8b9306/packages/llvm/llvm.7.0.0/files/fix-shared.patch";
+      sha256 = "1p98j3b1vrryfn1xa7i50m6mmm4dyw5ldafq6kyh9sfmdihz4zsx";
+    })
+    # fixes path for linker to find internal libllvm.a when linking final executable with ocaml-llvm
+    ./ccopt.patch
+  ];
 
   cmakeFlags = [
     "-DLLVM_OCAML_OUT_OF_TREE=TRUE"
```

but then I get the same error with zarith:
```
      ocamlc hello_world.bc (exit 2)
(cd _build/default && /nix/store/5dz2lpr38bn87vcxsm4nkphvg5d158mz-ocaml-4.10.2/bin/ocamlc.opt -w @1..3@5..28@30..39@43@46..47@49..57@61..62-40 -strict-sequence -strict-formats -short-paths -keep-locs -g -o hello_world.bc /nix/store/0xkx9bq8cgs8k684jcj9hvvgpfspnc9i-ocaml4.10.2-zarith-1.12/lib/ocaml/4.10.2/site-lib/zarith/zarith.cma /nix/store/9rqrmgvmgdcp4r1bnw9a08k4wan2gsl1-ocaml-llvm-8.0.1/lib/ocaml/4.10.2/site-lib/llvm/llvm/llvm.cma .hello_world.eobjs/byte/dune__exe__Hello_world.cmo)
/nix/store/8xiqj7nkx1z0mxhda9pcl8fa51zmxqd1-binutils-2.35.1/bin/ld : ne peut trouver -lzarith
collect2: erreur: ld a retourné le statut de sortie 1
File "_none_", line 1:
Error: Error while building custom runtime system
```
and zarith build system does not seem faulty to me.



**Expected behavior**
the example project links.


**Additional context**
* it works when compiling in native mode (as opposed to bytecode).
* bytecode compilation works with zarith only (getting rid of llvm)

Ping maintainers:
@thoughtpolice  @vbgl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119532
