From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lustre-v6: rename from ocamlPackages.lustre-v6
Date: Wed, 01 Mar 2023 21:16:03 +0000
Message-ID: <219052.patch.3a8586988dda@nixpkgs.nixlore.dev>
In-Reply-To: <219052@nixpkgs.nixlore.dev>
References: <219052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219052/commits/3a8586988dda2e6eacb3f471713cd62c39572e76
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/lustre-v6/default.nix           | 28 +++++++++++++++++++
 .../ocaml-modules/lustre-v6/default.nix       | 28 -------------------
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/ocaml-packages.nix             |  2 --
 4 files changed, 30 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/development/compilers/lustre-v6/default.nix
 delete mode 100644 pkgs/development/ocaml-modules/lustre-v6/default.nix

diff --git a/pkgs/development/compilers/lustre-v6/default.nix b/pkgs/development/compilers/lustre-v6/default.nix
new file mode 100644
index 000000000000..146e14718a0f
--- /dev/null
+++ b/pkgs/development/compilers/lustre-v6/default.nix
@@ -0,0 +1,28 @@
+{ lib, ocamlPackages, fetchurl }:
+
+ocamlPackages.buildDunePackage rec {
+  pname = "lustre-v6";
+  version = "6.107.3";
+
+  minimalOCamlVersion = "4.12";
+
+  src = fetchurl {
+    url = "https://www-verimag.imag.fr/DIST-TOOLS/SYNCHRONE/pool/lustre-v6.v${version}.tgz";
+    hash = "sha256-z3cljDyxtotCGUIdYEzYu7fQd04RC3hhWpROcMh6Zng=";
+  };
+
+  propagatedBuildInputs = with ocamlPackages; [
+    extlib
+    lutils
+    rdbg
+    yaml
+  ];
+
+  meta = with lib; {
+    description = "Lustre V6 compiler";
+    homepage = "https://www-verimag.imag.fr/lustre-v6.html";
+    license = licenses.cecill21;
+    maintainers = with maintainers; [ delta wegank ];
+    mainProgram = "lv6";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/lustre-v6/default.nix b/pkgs/development/ocaml-modules/lustre-v6/default.nix
deleted file mode 100644
index 97084b913edb..000000000000
--- a/pkgs/development/ocaml-modules/lustre-v6/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, buildDunePackage, fetchurl, extlib, lutils, rdbg, yaml }:
-
-buildDunePackage rec {
-  pname = "lustre-v6";
-  version = "6.107.3";
-
-  minimalOCamlVersion = "4.12";
-
-  src = fetchurl {
-    url = "https://www-verimag.imag.fr/DIST-TOOLS/SYNCHRONE/pool/lustre-v6.v${version}.tgz";
-    hash = "sha256-z3cljDyxtotCGUIdYEzYu7fQd04RC3hhWpROcMh6Zng=";
-  };
-
-  propagatedBuildInputs = [
-    extlib
-    lutils
-    rdbg
-    yaml
-  ];
-
-  meta = with lib; {
-    description = "Lustre V6 compiler";
-    homepage = "https://www-verimag.imag.fr/lustre-v6.html";
-    license = licenses.cecill21;
-    maintainers = with maintainers; [ delta wegank ];
-    mainProgram = "lv6";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a07b7d8e8e05..55841b296698 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15411,6 +15411,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices Security;
   };
 
+  lustre-v6 = callPackage ../development/compilers/lustre-v6 { };
+
   manticore = callPackage ../development/compilers/manticore { };
 
   marst = callPackage ../development/compilers/marst { };
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index b91c1ae009ba..6b5db6b0c4b3 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -775,8 +775,6 @@ let
 
     lua-ml = callPackage ../development/ocaml-modules/lua-ml { };
 
-    lustre-v6 = callPackage ../development/ocaml-modules/lustre-v6 { };
-
     lutils = callPackage ../development/ocaml-modules/lutils { };
 
     luv = callPackage ../development/ocaml-modules/luv {
