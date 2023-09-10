From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] base16-shell-preview: migrate to by-name
Date: Sun, 10 Sep 2023 14:21:24 +0000
Message-ID: <254417.patch.35e8531e6693@nixpkgs.nixlore.dev>
In-Reply-To: <254417@nixpkgs.nixlore.dev>
References: <254417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254417/commits/35e8531e669396a2c99772a1aa728db828a7fb9b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ba/base16-shell-preview/package.nix       | 29 +++++++++++++++++++
 pkgs/misc/base16-shell-preview/default.nix    | 29 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 29 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/ba/base16-shell-preview/package.nix
 delete mode 100644 pkgs/misc/base16-shell-preview/default.nix

diff --git a/pkgs/by-name/ba/base16-shell-preview/package.nix b/pkgs/by-name/ba/base16-shell-preview/package.nix
new file mode 100644
index 000000000000..bd1c8508023d
--- /dev/null
+++ b/pkgs/by-name/ba/base16-shell-preview/package.nix
@@ -0,0 +1,29 @@
+{ lib
+, python3Packages
+, fetchPypi
+}:
+
+let
+  pname = "base16-shell-preview";
+  version = "1.0.0";
+in
+python3Packages.buildPythonApplication {
+  inherit pname version;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "${lib.replaceStrings ["-"] ["_"] pname}";
+    hash = "sha256-retnbxjdjo+NeA1B0+jpM9kToAX/Rh0ze0yNF9AfDiU=";
+  };
+
+  # If enabled, it will attempt to run '__init__.py, failing by trying to write
+  # at "/homeless-shelter" as HOME
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/nvllsvm/base16-shell-preview";
+    description = "Browse and preview Base16 Shell themes in your terminal";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+  };
+}
diff --git a/pkgs/misc/base16-shell-preview/default.nix b/pkgs/misc/base16-shell-preview/default.nix
deleted file mode 100644
index bd1c8508023d..000000000000
--- a/pkgs/misc/base16-shell-preview/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib
-, python3Packages
-, fetchPypi
-}:
-
-let
-  pname = "base16-shell-preview";
-  version = "1.0.0";
-in
-python3Packages.buildPythonApplication {
-  inherit pname version;
-
-  src = fetchPypi {
-    inherit version;
-    pname = "${lib.replaceStrings ["-"] ["_"] pname}";
-    hash = "sha256-retnbxjdjo+NeA1B0+jpM9kToAX/Rh0ze0yNF9AfDiU=";
-  };
-
-  # If enabled, it will attempt to run '__init__.py, failing by trying to write
-  # at "/homeless-shelter" as HOME
-  doCheck = false;
-
-  meta = {
-    homepage = "https://github.com/nvllsvm/base16-shell-preview";
-    description = "Browse and preview Base16 Shell themes in your terminal";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4516f0a076b..fd8602077e7d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4259,8 +4259,6 @@ with pkgs;
 
   bar = callPackage ../tools/system/bar { };
 
-  base16-shell-preview = callPackage ../misc/base16-shell-preview { };
-
   base16-builder = callPackage ../misc/base16-builder { };
 
   basex = callPackage ../tools/text/xml/basex { };
