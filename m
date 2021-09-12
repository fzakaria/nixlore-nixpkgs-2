From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.{adjustText -> adjusttext}: PEP-503 naming
Date: Sun, 12 Sep 2021 02:17:39 +0000
Message-ID: <137462.patch.975d350d51db@nixpkgs.nixlore.dev>
In-Reply-To: <137462@nixpkgs.nixlore.dev>
References: <137462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137462/commits/975d350d51db0bcd956e5f57afd14ba53606144c
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/adjustText/default.nix     | 29 -------------------
 .../python-modules/adjusttext/default.nix     | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 30 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/development/python-modules/adjustText/default.nix
 create mode 100644 pkgs/development/python-modules/adjusttext/default.nix

diff --git a/pkgs/development/python-modules/adjustText/default.nix b/pkgs/development/python-modules/adjustText/default.nix
deleted file mode 100644
index 56f0fa930521..000000000000
--- a/pkgs/development/python-modules/adjustText/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ buildPythonPackage
-, numpy
-, matplotlib
-, fetchFromGitHub
-, lib
-}:
-
-buildPythonPackage rec {
-  pname = "adjustText";
-  version = "0.7.3";
-
-  src = fetchFromGitHub {
-    owner = "Phlya";
-    repo = pname;
-    rev = version;
-    sha256 = "02apaznnnmwmrn342f22dj5dldn56gdl9v5qix07ah6kgp9503yw";
-  };
-
-  propagatedBuildInputs = [ matplotlib numpy ];
-
-  pythonImportsCheck = [ "adjustText" ];
-
-  meta = with lib; {
-    description = "Iteratively adjust text position in matplotlib plots to minimize overlaps";
-    homepage    = "https://github.com/Phlya/adjustText";
-    license     = licenses.mit;
-    maintainers = with maintainers; [ samuela ];
-  };
-}
diff --git a/pkgs/development/python-modules/adjusttext/default.nix b/pkgs/development/python-modules/adjusttext/default.nix
new file mode 100644
index 000000000000..5a1d3f936ec0
--- /dev/null
+++ b/pkgs/development/python-modules/adjusttext/default.nix
@@ -0,0 +1,29 @@
+{ buildPythonPackage
+, numpy
+, matplotlib
+, fetchFromGitHub
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "adjusttext";
+  version = "0.7.3";
+
+  src = fetchFromGitHub {
+    owner = "Phlya";
+    repo = pname;
+    rev = version;
+    sha256 = "02apaznnnmwmrn342f22dj5dldn56gdl9v5qix07ah6kgp9503yw";
+  };
+
+  propagatedBuildInputs = [ matplotlib numpy ];
+
+  pythonImportsCheck = [ "adjustText" ];
+
+  meta = with lib; {
+    description = "Iteratively adjust text position in matplotlib plots to minimize overlaps";
+    homepage = "https://github.com/Phlya/adjustText";
+    license = licenses.mit;
+    maintainers = with maintainers; [ samuela ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0d49c4611c1f..a08e8d1f79f8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -209,7 +209,7 @@ in {
 
   adguardhome = callPackage ../development/python-modules/adguardhome { };
 
-  adjustText = callPackage ../development/python-modules/adjustText { };
+  adjusttext = callPackage ../development/python-modules/adjusttext { };
 
   advantage-air = callPackage ../development/python-modules/advantage-air { };
 
