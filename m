From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcsh: migrate to by-name
Date: Sat, 09 Sep 2023 20:18:53 +0000
Message-ID: <254285.patch.d516ca1d740c@nixpkgs.nixlore.dev>
In-Reply-To: <254285@nixpkgs.nixlore.dev>
References: <254285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254285/commits/d516ca1d740c430088bc93292a04a000c48739d3
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcsh/package.nix | 50 ++++++++++++++++++++++++++++++++
 pkgs/shells/tcsh/default.nix     | 50 --------------------------------
 pkgs/top-level/all-packages.nix  |  2 --
 3 files changed, 50 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/tc/tcsh/package.nix
 delete mode 100644 pkgs/shells/tcsh/default.nix

diff --git a/pkgs/by-name/tc/tcsh/package.nix b/pkgs/by-name/tc/tcsh/package.nix
new file mode 100644
index 000000000000..4fa358fbb7c3
--- /dev/null
+++ b/pkgs/by-name/tc/tcsh/package.nix
@@ -0,0 +1,50 @@
+{ lib
+, stdenv
+, fetchurl
+, libxcrypt
+, ncurses
+, buildPackages
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tcsh";
+  version = "6.24.10";
+
+  src = fetchurl {
+    url = "mirror://tcsh/tcsh-${finalAttrs.version}.tar.gz";
+    hash = "sha256-E0dcD763QTnTPteTvwD/u7KsLcn7HURGekEHYKujZmQ=";
+  };
+
+  strictDeps = true;
+
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+  ];
+
+  buildInputs = [
+    libxcrypt
+    ncurses
+  ];
+
+  passthru.shellPath = "/bin/tcsh";
+
+  meta = {
+    homepage = "https://www.tcsh.org/";
+    description = "An enhanced version of the Berkeley UNIX C shell (csh)";
+    longDescription = ''
+      tcsh is an enhanced but completely compatible version of the Berkeley UNIX
+      C shell, csh. It is a command language interpreter usable both as an
+      interactive login shell and a shell script command processor.
+
+      It includes:
+      - command-line editor
+      - programmable word completion
+      - spelling correction
+      - history mechanism
+      - job control
+    '';
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/shells/tcsh/default.nix b/pkgs/shells/tcsh/default.nix
deleted file mode 100644
index 4fa358fbb7c3..000000000000
--- a/pkgs/shells/tcsh/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, libxcrypt
-, ncurses
-, buildPackages
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "tcsh";
-  version = "6.24.10";
-
-  src = fetchurl {
-    url = "mirror://tcsh/tcsh-${finalAttrs.version}.tar.gz";
-    hash = "sha256-E0dcD763QTnTPteTvwD/u7KsLcn7HURGekEHYKujZmQ=";
-  };
-
-  strictDeps = true;
-
-  depsBuildBuild = [
-    buildPackages.stdenv.cc
-  ];
-
-  buildInputs = [
-    libxcrypt
-    ncurses
-  ];
-
-  passthru.shellPath = "/bin/tcsh";
-
-  meta = {
-    homepage = "https://www.tcsh.org/";
-    description = "An enhanced version of the Berkeley UNIX C shell (csh)";
-    longDescription = ''
-      tcsh is an enhanced but completely compatible version of the Berkeley UNIX
-      C shell, csh. It is a command language interpreter usable both as an
-      interactive login shell and a shell script command processor.
-
-      It includes:
-      - command-line editor
-      - programmable word completion
-      - spelling correction
-      - history mechanism
-      - job control
-    '';
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8fc010f7e7b..7a6a0d95f7c2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15394,8 +15394,6 @@ with pkgs;
 
   scponly = callPackage ../shells/scponly { };
 
-  tcsh = callPackage ../shells/tcsh { };
-
   rush = callPackage ../shells/rush { };
 
   xonsh = callPackage ../shells/xonsh/wrapper.nix { };
