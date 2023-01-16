From: "Cyril Cohen" <cohen@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added graph-theory plannar
Date: Mon, 16 Jan 2023 19:52:19 +0000
Message-ID: <211137.patch.28b9922d6ee2@nixpkgs.nixlore.dev>
In-Reply-To: <211137@nixpkgs.nixlore.dev>
References: <211137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211137/commits/28b9922d6ee2b6fcde3a93d4f92c25b9d7a3f0ed
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graph-theory-planar/default.nix           | 32 +++++++++++++++++++
 .../coq-modules/graph-theory/default.nix      |  6 ++--
 pkgs/top-level/coq-packages.nix               |  1 +
 3 files changed, 37 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/coq-modules/graph-theory-planar/default.nix

diff --git a/pkgs/development/coq-modules/graph-theory-planar/default.nix b/pkgs/development/coq-modules/graph-theory-planar/default.nix
new file mode 100644
index 000000000000..52f08ca5ea88
--- /dev/null
+++ b/pkgs/development/coq-modules/graph-theory-planar/default.nix
@@ -0,0 +1,32 @@
+{ lib, mkCoqDerivation, coq, mathcomp-algebra, mathcomp-finmap
+, mathcomp-fingroup, graph-theory, fourcolor
+, hierarchy-builder, version ? null }:
+
+with lib;
+
+mkCoqDerivation {
+  pname = "graph-theory-planar";
+
+  release."0.9.1".sha256 = "sha256-lRRY+501x+DqNeItBnbwYIqWLDksinWIY4x/iojRNYU=";
+
+  releaseRev = v: "v${v}";
+
+  inherit version;
+  defaultVersion = with versions; switch coq.coq-version [
+    { case = range "8.14" "8.16"; out = "0.9.1"; }
+  ] null;
+
+  propagatedBuildInputs = [ mathcomp-algebra mathcomp-finmap mathcomp-fingroup hierarchy-builder
+                            graph-theory fourcolor ];
+
+  meta = {
+    description = "Graph theory results on planarity in Coq and MathComp";
+    longDescription = ''
+      Formal definitions and results on graph planarity in Coq using the Mathematical Components
+      library, including Wagner's Theorem. Relies on hypermaps and other notions developed
+      as part of the Coq proof of the Four-Color Theorem.
+    '';
+    maintainers = with maintainers; [ cohencyril ];
+    license = licenses.cecill-b;
+  };
+}
diff --git a/pkgs/development/coq-modules/graph-theory/default.nix b/pkgs/development/coq-modules/graph-theory/default.nix
index c2fca0a16a71..7ac190e844e3 100644
--- a/pkgs/development/coq-modules/graph-theory/default.nix
+++ b/pkgs/development/coq-modules/graph-theory/default.nix
@@ -1,5 +1,5 @@
-{ lib, mkCoqDerivation, coq, mathcomp-algebra, mathcomp-finmap, mathcomp-fingroup
-, hierarchy-builder, version ? null }:
+{ lib, mkCoqDerivation, coq, mathcomp-algebra, mathcomp-finmap
+, mathcomp-fingroup, hierarchy-builder, version ? null }:
 
 with lib;
 
@@ -7,11 +7,13 @@ mkCoqDerivation {
   pname = "graph-theory";
 
   release."0.9".sha256 = "sha256-Hl3JS9YERD8QQziXqZ9DqLHKp63RKI9HxoFYWSkJQZI=";
+  release."0.9.1".sha256 = "sha256-lRRY+501x+DqNeItBnbwYIqWLDksinWIY4x/iojRNYU=";
 
   releaseRev = v: "v${v}";
 
   inherit version;
   defaultVersion = with versions; switch coq.coq-version [
+    { case = range "8.14" "8.16"; out = "0.9.1"; }
     { case = range "8.13" "8.16"; out = "0.9"; }
   ] null;
 
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index 261bfb09f410..62f225cc8ffa 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -54,6 +54,7 @@ let
       gappalib = callPackage ../development/coq-modules/gappalib {};
       goedel = callPackage ../development/coq-modules/goedel {};
       graph-theory = callPackage ../development/coq-modules/graph-theory {};
+      graph-theory-planar = callPackage ../development/coq-modules/graph-theory-planar {};
       heq = callPackage ../development/coq-modules/heq {};
       hierarchy-builder = callPackage ../development/coq-modules/hierarchy-builder {};
       HoTT = callPackage ../development/coq-modules/HoTT {};
