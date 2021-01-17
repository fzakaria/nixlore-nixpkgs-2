From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] qmk_cli: init at 0.0.39
Date: Sun, 17 Jan 2021 15:28:12 +0000
Message-ID: <109639.patch.85c87befd24f@nixpkgs.nixlore.dev>
In-Reply-To: <109639@nixpkgs.nixlore.dev>
References: <109639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109639/commits/85c87befd24f2b7f0f5a5b51c2f248d8eb1b7d98
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/qmk/cli.nix | 39 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  3 ++-
 2 files changed, 41 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/misc/qmk/cli.nix

diff --git a/pkgs/development/misc/qmk/cli.nix b/pkgs/development/misc/qmk/cli.nix
new file mode 100644
index 000000000000..ed367730b1c4
--- /dev/null
+++ b/pkgs/development/misc/qmk/cli.nix
@@ -0,0 +1,39 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, python3Packages
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "qmk_cli";
+  version = "0.0.39";
+
+  src = fetchFromGitHub {
+    owner = "qmk";
+    repo = pname;
+    rev = version;
+    hash = "sha256-iBPRjFxPc14+56V2AzK+YVt0XKG8lq4ULYbvntlAVzQ=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    appdirs
+    dotty-dict
+    flake8
+    hjson
+    jsonschema
+    milc
+    nose2
+    pygments
+    setuptools-scm
+    yapf
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://qmk.fm";
+    description = "A command-line program to help users work with QMK tools";
+    license = with licenses; mit;
+    maintainers = with maintainers; [ AndersonTorres ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 030b922b6cb7..c7c6a1c125ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30703,6 +30703,7 @@ in
 
   pentablet-driver = libsForQt5.callPackage ../misc/drivers/pentablet-driver { };
 
+  qmk_cli = python3Packages.callPackage ../development/misc/qmk/cli.nix { };
   qmk_firmware = callPackage ../development/misc/qmk/firmware.nix {
     avrgcc = pkgsCross.avr.buildPackages.gcc;
     avrbinutils = pkgsCross.avr.buildPackages.binutils;
@@ -30715,7 +30716,7 @@ in
   newlib = callPackage ../development/misc/newlib { };
   newlibCross = callPackage ../development/misc/newlib {
     stdenv = crossLibcStdenv;
-    };
+  };
 
   omnisharp-roslyn = callPackage ../development/tools/omnisharp-roslyn { };
 
