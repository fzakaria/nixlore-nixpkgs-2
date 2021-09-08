From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] python3Packages.gast: init 0.4.0, 0.5.1 -> 0.5.2
Date: Wed, 08 Sep 2021 05:35:13 +0000
Message-ID: <137069.patch.44b470836b48@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069/commits/44b470836b485e29ebda4377ba02f9eabdf70bac
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gast/common.nix            | 28 ++++++++++++++++
 .../python-modules/gast/default.nix           | 32 ++++++-------------
 pkgs/top-level/python-packages.nix            |  5 ++-
 3 files changed, 41 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/python-modules/gast/common.nix

diff --git a/pkgs/development/python-modules/gast/common.nix b/pkgs/development/python-modules/gast/common.nix
new file mode 100644
index 000000000000..f2cde13dc829
--- /dev/null
+++ b/pkgs/development/python-modules/gast/common.nix
@@ -0,0 +1,28 @@
+{ astunparse
+, buildPythonPackage
+, fetchFromGitHub
+, lib
+, sha256
+, version
+}:
+
+buildPythonPackage rec {
+  inherit version;
+  pname = "gast";
+
+  src = fetchFromGitHub {
+    inherit sha256;
+    owner = "serge-sans-paille";
+    repo = "gast";
+    rev = version;
+  };
+
+  checkInputs = [ astunparse ];
+
+  meta = with lib; {
+    description = "GAST provides a compatibility layer between the AST of various Python versions, as produced by ast.parse from the standard ast module.";
+    homepage = "https://github.com/serge-sans-paille/gast/";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ jyp cpcloud ];
+  };
+}
diff --git a/pkgs/development/python-modules/gast/default.nix b/pkgs/development/python-modules/gast/default.nix
index f374378d9865..160227c74681 100644
--- a/pkgs/development/python-modules/gast/default.nix
+++ b/pkgs/development/python-modules/gast/default.nix
@@ -1,26 +1,12 @@
-{ lib
-, fetchFromGitHub
-, buildPythonPackage
-, astunparse
-}:
-
-buildPythonPackage rec {
-  pname = "gast";
-  version = "0.5.1";
-
-  src = fetchFromGitHub {
-    owner = "serge-sans-paille";
-    repo = "gast";
-    rev = version;
-    sha256 = "1gph45frnj47lfr6idiyxrb3gk7vzc9rni9cijmcyz10dyx5kgwa";
+self: rec {
+  # Used by tensorflow 2.6.0
+  gast_0_4 = self.callPackage ./common.nix {
+    version = "0.4.0";
+    sha256 = "sha256:0zhca08ij3rgrpcr3w385dfiwng129s44wsnmcxg7jhbqpyz2s5y";
   };
-
-  checkInputs = [ astunparse ];
-
-  meta = with lib; {
-    description = "GAST provides a compatibility layer between the AST of various Python versions, as produced by ast.parse from the standard ast module.";
-    homepage = "https://github.com/serge-sans-paille/gast/";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ jyp cpcloud ];
+  gast_0_5 = self.callPackage ./common.nix {
+    version = "0.5.2";
+    sha256 = "sha256:05vysdd9hlivq91xyspsjj560xfsjcsjp8491cl0j4p5b1lsmzxa";
   };
+  gast = gast_0_5;
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b1ff518f712..07dd487fa555 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2836,7 +2836,10 @@ in {
 
   garminconnect-ha = callPackage ../development/python-modules/garminconnect-ha { };
 
-  gast = callPackage ../development/python-modules/gast { };
+  inherit (import ../development/python-modules/gast self)
+    gast_0_4
+    gast_0_5
+    gast;
 
   garages-amsterdam = callPackage ../development/python-modules/garages-amsterdam { };
 
