From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nawk: migrate to by-name hierarchy
Date: Sat, 16 Sep 2023 04:26:21 +0000
Message-ID: <255421.patch.e19cbc57943b@nixpkgs.nixlore.dev>
In-Reply-To: <255421@nixpkgs.nixlore.dev>
References: <255421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255421/commits/e19cbc57943b9d63e22ec7ef069faf964ec71254
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nawk/package.nix | 40 ++++++++++++++++++++++++++++++++
 pkgs/tools/text/nawk/default.nix | 40 --------------------------------
 pkgs/top-level/all-packages.nix  |  2 --
 3 files changed, 40 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/na/nawk/package.nix
 delete mode 100644 pkgs/tools/text/nawk/default.nix

diff --git a/pkgs/by-name/na/nawk/package.nix b/pkgs/by-name/na/nawk/package.nix
new file mode 100644
index 000000000000..756b5aa12e61
--- /dev/null
+++ b/pkgs/by-name/na/nawk/package.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, fetchFromGitHub, bison, buildPackages, installShellFiles }:
+
+stdenv.mkDerivation rec {
+  pname = "nawk";
+  version = "20230909";
+
+  src = fetchFromGitHub {
+    owner = "onetrueawk";
+    repo = "awk";
+    rev = version;
+    hash = "sha256-sBJ+ToFkhU5Ei84nqzbS0bUbsa+60iLSz2oeV5+PXEk=";
+  };
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  nativeBuildInputs = [ bison installShellFiles ];
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "HOSTCC=${if stdenv.buildPlatform.isDarwin then "clang" else "cc"}"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 a.out "$out/bin/nawk"
+    installManPage awk.1
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "The one, true implementation of AWK";
+    longDescription = ''
+       This is the version of awk described in "The AWK Programming
+       Language", by Al Aho, Brian Kernighan, and Peter Weinberger
+       (Addison-Wesley, 1988, ISBN 0-201-07981-X).
+    '';
+    homepage = "https://www.cs.princeton.edu/~bwk/btl.mirror/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.konimex ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/tools/text/nawk/default.nix b/pkgs/tools/text/nawk/default.nix
deleted file mode 100644
index 756b5aa12e61..000000000000
--- a/pkgs/tools/text/nawk/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, bison, buildPackages, installShellFiles }:
-
-stdenv.mkDerivation rec {
-  pname = "nawk";
-  version = "20230909";
-
-  src = fetchFromGitHub {
-    owner = "onetrueawk";
-    repo = "awk";
-    rev = version;
-    hash = "sha256-sBJ+ToFkhU5Ei84nqzbS0bUbsa+60iLSz2oeV5+PXEk=";
-  };
-
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [ bison installShellFiles ];
-  makeFlags = [
-    "CC=${stdenv.cc.targetPrefix}cc"
-    "HOSTCC=${if stdenv.buildPlatform.isDarwin then "clang" else "cc"}"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm755 a.out "$out/bin/nawk"
-    installManPage awk.1
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "The one, true implementation of AWK";
-    longDescription = ''
-       This is the version of awk described in "The AWK Programming
-       Language", by Al Aho, Brian Kernighan, and Peter Weinberger
-       (Addison-Wesley, 1988, ISBN 0-201-07981-X).
-    '';
-    homepage = "https://www.cs.princeton.edu/~bwk/btl.mirror/";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.konimex ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19462204a112..6f303e3b1d81 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11026,8 +11026,6 @@ with pkgs;
 
   navilu-font = callPackage ../data/fonts/navilu { stdenv = stdenvNoCC; };
 
-  nawk = callPackage ../tools/text/nawk { };
-
   nbd = callPackage ../tools/networking/nbd { };
   xnbd = callPackage ../tools/networking/xnbd { };
 
