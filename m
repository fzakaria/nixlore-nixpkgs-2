From: "Simon Schoeters" <b2282e9d-46e8-4ec4-946a-b6ad84078b1c@astil.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] Use new packge location convention
Date: Wed, 05 Apr 2023 19:16:21 +0000
Message-ID: <224858.patch.cc298ebf7dfc@nixpkgs.nixlore.dev>
In-Reply-To: <224858@nixpkgs.nixlore.dev>
References: <224858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224858/commits/cc298ebf7dfc1d3b33c13b60101449955d8346f1
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalingo/package.nix        | 28 +++++++++++++++++++++
 pkgs/development/tools/scalingo/default.nix | 28 ---------------------
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 28 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/by-name/sc/scalingo/package.nix
 delete mode 100644 pkgs/development/tools/scalingo/default.nix

diff --git a/pkgs/by-name/sc/scalingo/package.nix b/pkgs/by-name/sc/scalingo/package.nix
new file mode 100644
index 000000000000..e5dc59a758fa
--- /dev/null
+++ b/pkgs/by-name/sc/scalingo/package.nix
@@ -0,0 +1,28 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "scalingo";
+  version = "1.29.1";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = "cli";
+    rev = version;
+    hash = "sha256-xBf+LIwlpauJd/0xJIQdfEa0rxph3BJPuMY4+0s+Bb4=";
+  };
+
+  vendorHash = null;
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  meta = with lib; {
+    description = "Command line client for the Scalingo PaaS";
+    homepage = "https://doc.scalingo.com/platform/cli/start";
+    changelog = "https://github.com/Scalingo/cli/blob/master/CHANGELOG.md";
+    license = licenses.bsdOriginal;
+    maintainers = with maintainers; [ cimm ];
+    platforms = with lib.platforms; unix;
+  };
+}
diff --git a/pkgs/development/tools/scalingo/default.nix b/pkgs/development/tools/scalingo/default.nix
deleted file mode 100644
index e5dc59a758fa..000000000000
--- a/pkgs/development/tools/scalingo/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "scalingo";
-  version = "1.29.1";
-
-  src = fetchFromGitHub {
-    owner = pname;
-    repo = "cli";
-    rev = version;
-    hash = "sha256-xBf+LIwlpauJd/0xJIQdfEa0rxph3BJPuMY4+0s+Bb4=";
-  };
-
-  vendorHash = null;
-
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
-  meta = with lib; {
-    description = "Command line client for the Scalingo PaaS";
-    homepage = "https://doc.scalingo.com/platform/cli/start";
-    changelog = "https://github.com/Scalingo/cli/blob/master/CHANGELOG.md";
-    license = licenses.bsdOriginal;
-    maintainers = with maintainers; [ cimm ];
-    platforms = with lib.platforms; unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8fa331b8654d..7f2102cb2dba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17282,8 +17282,6 @@ with pkgs;
   };
   scalafmt = callPackage ../development/tools/scalafmt { };
 
-  scalingo = callPackage ../development/tools/scalingo { };
-
   scryer-prolog = callPackage ../development/compilers/scryer-prolog { };
 
   sdcc = callPackage ../development/compilers/sdcc {
