From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_078/100]_ocamlPackages.pythonlib:_0.15.0_=E2=86=92_0.15.?= =?utf-8?q?1?=
Date: Wed, 04 Jan 2023 17:30:12 +0000
Message-ID: <209067.patch.cbe419ed4c8f@nixpkgs.nixlore.dev>
In-Reply-To: <209067@nixpkgs.nixlore.dev>
References: <209067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209067/commits/cbe419ed4c8f98bd82d169c321d339ea30904f1f
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e656ac406a50aca4a01d0b143edcc413ab4cfa63)
---
 .../ocaml-modules/janestreet/0.15.nix         |  6 ++---
 .../ocaml-modules/janestreet/pythonlib.patch  | 22 -------------------
 2 files changed, 3 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/janestreet/pythonlib.patch

diff --git a/pkgs/development/ocaml-modules/janestreet/0.15.nix b/pkgs/development/ocaml-modules/janestreet/0.15.nix
index 676bea0e47fe..7201bc207aaa 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.15.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.15.nix
@@ -826,11 +826,11 @@ with self;
 
   pythonlib = janePackage {
     pname = "pythonlib";
-    hash = "0p88vmp19zmr0r58dz6sawsmbn4yi2vyymad2c82kp93kg66nm1v";
+    version = "0.15.1";
+    hash = "sha256-j8WXVTEiBmHtoTjkbnIh31vC4IghfAMaEL19nDLx3mc=";
     meta.description = "A library to help writing wrappers around ocaml code for python";
-    patches = lib.optional (lib.versionAtLeast ocaml.version "4.13") ./pythonlib.patch;
+    buildInputs = [ ppx_optcomp ];
     propagatedBuildInputs = [ ppx_expect ppx_let ppx_python stdio typerep ];
-    meta.broken = lib.versionAtLeast ocaml.version "4.14";
   };
 
   re2 = janePackage {
diff --git a/pkgs/development/ocaml-modules/janestreet/pythonlib.patch b/pkgs/development/ocaml-modules/janestreet/pythonlib.patch
deleted file mode 100644
index 71a32fd0236c..000000000000
--- a/pkgs/development/ocaml-modules/janestreet/pythonlib.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/src/type.ml b/src/type.ml
-index 8a9e648..3f3b0e9 100644
---- a/src/type.ml
-+++ b/src/type.ml
-@@ -31,12 +31,12 @@ let of_type_desc type_desc ~env =
-     | Tunivar _ -> Or_error.error_string "not handled: Tunivar"
-     | Tvariant _ -> Or_error.error_string "not handled: Tvariant"
-     | Tnil -> Or_error.error_string "not handled: Tnil"
--    | Tobject (_, _) -> Or_error.error_string "not handled: Tobject"
--    | Tfield (_, _, _, _) -> Or_error.error_string "not handled: Tfield"
--    | Tpackage (_, _, _) -> Or_error.error_string "not handled: Tpackage"
--    | Tpoly (_, _) -> Or_error.error_string "not handled: Tpoly"
-+    | Tobject _ -> Or_error.error_string "not handled: Tobject"
-+    | Tfield _ -> Or_error.error_string "not handled: Tfield"
-+    | Tpackage _ -> Or_error.error_string "not handled: Tpackage"
-+    | Tpoly _ -> Or_error.error_string "not handled: Tpoly"
-     | Tlink e -> walk e.desc
--    | Tsubst e -> walk e.desc
-+    | Tsubst (e, _) -> walk e.desc
-     | Ttuple es ->
-       let%bind tuple = List.map es ~f:(fun e -> walk e.desc) |> Or_error.all in
-       (match tuple with
