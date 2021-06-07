From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] reason: refactoring
Date: Mon, 07 Jun 2021 13:09:18 +0000
Message-ID: <126066.patch.296b62ad5084@nixpkgs.nixlore.dev>
In-Reply-To: <126066@nixpkgs.nixlore.dev>
References: <126066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126066/commits/296b62ad50848d40ff93f8c5103346f7aecd12e4
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/reason/default.nix | 28 +++++++++++++++----
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/reason/default.nix b/pkgs/development/compilers/reason/default.nix
index a65748d06422..54454d151056 100644
--- a/pkgs/development/compilers/reason/default.nix
+++ b/pkgs/development/compilers/reason/default.nix
@@ -13,11 +13,27 @@ stdenv.mkDerivation rec {
     sha256 = "0m6ldrci1a4j0qv1cbwh770zni3al8qxsphl353rv19f6rblplhs";
   };
 
-  nativeBuildInputs = [ makeWrapper menhir ];
-
-  propagatedBuildInputs = [ menhirLib merlin-extend ppx_tools_versioned ];
-
-  buildInputs = [ ocaml findlib dune_2 cppo fix utop menhir menhirSdk ];
+  nativeBuildInputs = [
+    makeWrapper
+    menhir
+  ];
+
+  propagatedBuildInputs = [
+    menhirLib
+    merlin-extend
+    ppx_tools_versioned
+  ];
+
+  buildInputs = [
+    cppo
+    dune_2
+    findlib
+    fix
+    menhir
+    menhirSdk
+    ocaml
+    utop
+  ];
 
   buildFlags = [ "build" ]; # do not "make tests" before reason lib is installed
 
@@ -34,6 +50,6 @@ stdenv.mkDerivation rec {
     description = "Facebook's friendly syntax to OCaml";
     license = licenses.mit;
     inherit (ocaml.meta) platforms;
-    maintainers = [ maintainers.volth ];
+    maintainers = with maintainers; [ volth ];
   };
 }
