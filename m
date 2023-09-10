From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] rst2html5: migrate to by-name
Date: Sun, 10 Sep 2023 14:21:16 +0000
Message-ID: <254417.patch.3e310c942bc6@nixpkgs.nixlore.dev>
In-Reply-To: <254417@nixpkgs.nixlore.dev>
References: <254417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254417/commits/3e310c942bc6c8f48fb103cd503c0e0c6d8a6991
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rst2html5/package.nix | 25 +++++++++++++++++++++++++
 pkgs/tools/text/rst2html5/default.nix | 25 -------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 25 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/rs/rst2html5/package.nix
 delete mode 100644 pkgs/tools/text/rst2html5/default.nix

diff --git a/pkgs/by-name/rs/rst2html5/package.nix b/pkgs/by-name/rs/rst2html5/package.nix
new file mode 100644
index 000000000000..61b75130fe1b
--- /dev/null
+++ b/pkgs/by-name/rs/rst2html5/package.nix
@@ -0,0 +1,25 @@
+{ lib, python3Packages, fetchPypi }:
+
+python3Packages.buildPythonPackage rec {
+  pname = "rst2html5";
+  version = "2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Ejjja/fm6wXTf9YtjCYZsNDB8X5oAtyPoUIsYFDuZfc=";
+  };
+
+  buildInputs = with python3Packages; [
+    beautifulsoup4
+    docutils
+    genshi
+    pygments
+  ];
+
+  meta = with lib;{
+    homepage = "https://rst2html5.readthedocs.io/en/latest/";
+    description = "Converts ReSTructuredText to (X)HTML5";
+    license = licenses.mit;
+    maintainers = with maintainers; [ AndersonTorres ];
+  };
+}
diff --git a/pkgs/tools/text/rst2html5/default.nix b/pkgs/tools/text/rst2html5/default.nix
deleted file mode 100644
index 61b75130fe1b..000000000000
--- a/pkgs/tools/text/rst2html5/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, python3Packages, fetchPypi }:
-
-python3Packages.buildPythonPackage rec {
-  pname = "rst2html5";
-  version = "2.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Ejjja/fm6wXTf9YtjCYZsNDB8X5oAtyPoUIsYFDuZfc=";
-  };
-
-  buildInputs = with python3Packages; [
-    beautifulsoup4
-    docutils
-    genshi
-    pygments
-  ];
-
-  meta = with lib;{
-    homepage = "https://rst2html5.readthedocs.io/en/latest/";
-    description = "Converts ReSTructuredText to (X)HTML5";
-    license = licenses.mit;
-    maintainers = with maintainers; [ AndersonTorres ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9379d94fe33d..65e00afb2174 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12653,8 +12653,6 @@ with pkgs;
 
   rlci = callPackage ../development/interpreters/rlci { };
 
-  rst2html5 = callPackage ../tools/text/rst2html5 { };
-
   rst2pdf = with python3Packages; toPythonApplication rst2pdf;
 
   rstcheck = with python3Packages; toPythonApplication rstcheck;
