From: =?utf-8?q?Basile_Cl=C3=A9ment?= <basile.clement@ocamlpro.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages:_fixes_for_OCaml_=E2=89=A5_5.0?=
Date: Wed, 14 Jun 2023 09:14:52 +0000
Message-ID: <237711.patch.699465837530@nixpkgs.nixlore.dev>
In-Reply-To: <237711@nixpkgs.nixlore.dev>
References: <237711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237711/commits/699465837530997dcb4d9ab9d24b10660e51068d
X-GitHub-Login: bclement-ocp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cohttp/default.nix    |  6 ++++++
 pkgs/development/ocaml-modules/cohttp/generate.patch | 12 ++++++++++++
 pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix |  7 ++++++-
 3 files changed, 24 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/ocaml-modules/cohttp/generate.patch

diff --git a/pkgs/development/ocaml-modules/cohttp/default.nix b/pkgs/development/ocaml-modules/cohttp/default.nix
index 4747b7b8ef4c..f50d8ab4cf64 100644
--- a/pkgs/development/ocaml-modules/cohttp/default.nix
+++ b/pkgs/development/ocaml-modules/cohttp/default.nix
@@ -20,6 +20,12 @@ buildDunePackage rec {
 
   propagatedBuildInputs = [ base64 re stringext uri-sexp ];
 
+  patches = [ ./generate.patch ];
+
+  postPatch = ''
+    substituteInPlace cohttp/src/dune --replace "bytes" ""
+  '';
+
   doCheck = true;
   checkInputs = [ fmt alcotest crowbar ];
 
diff --git a/pkgs/development/ocaml-modules/cohttp/generate.patch b/pkgs/development/ocaml-modules/cohttp/generate.patch
new file mode 100644
index 000000000000..286656f1cebb
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cohttp/generate.patch
@@ -0,0 +1,12 @@
+diff -u a/cohttp/scripts/generate.ml b/cohttp/scripts/generate.ml
+--- a/cohttp/scripts/generate.ml	2023-06-14 10:32:52.333929097 +0200
++++ b/cohttp/scripts/generate.ml	2023-06-14 10:33:00.216042417 +0200
+@@ -94,7 +94,7 @@
+   Buffer.contents buf
+
+ let parse_error fmt =
+-  Printf.kprintf
++  Printf.ksprintf
+     (fun msg ->
+       Printf.eprintf "parse error: %s\n" msg;
+       exit 1)
diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
index 38709cc0531c..798aebb78f07 100644
--- a/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
+++ b/pkgs/development/ocaml-modules/ocaml-lsp/jsonrpc.nix
@@ -10,7 +10,12 @@
 }:
 
 let params =
-  if lib.versionAtLeast ocaml.version "4.14"
+  if lib.versionAtLeast ocaml.version "5.0"
+  then {
+    name = "lsp";
+    version = "1.15.1-5.0";
+    sha256 = "sha256-BlC79KKA2LMJkDLsG12PWJ0dN7Buj++LcoEfYbd0B80=";
+  } else if lib.versionAtLeast ocaml.version "4.14"
   then {
     name = "lsp";
     version = "1.14.2";
