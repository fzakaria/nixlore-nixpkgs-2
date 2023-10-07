From: "Jeremy" <jtbx@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dscanner: init at 0.15.2
Date: Sat, 07 Oct 2023 18:52:32 +0000
Message-ID: <259613.patch.4b39af07f2e8@nixpkgs.nixlore.dev>
In-Reply-To: <259613@nixpkgs.nixlore.dev>
References: <259613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259613/commits/4b39af07f2e8c8d5682dba023522b7c2851ee13d
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/dscanner/default.nix   | 49 +++++++++++++++++++
 pkgs/development/tools/dscanner/makefile.diff | 19 +++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/tools/dscanner/default.nix
 create mode 100644 pkgs/development/tools/dscanner/makefile.diff

diff --git a/pkgs/development/tools/dscanner/default.nix b/pkgs/development/tools/dscanner/default.nix
new file mode 100644
index 000000000000..f61e021ac02a
--- /dev/null
+++ b/pkgs/development/tools/dscanner/default.nix
@@ -0,0 +1,49 @@
+{ lib, stdenv, ldc, fetchFromGitHub }:
+
+let
+  dscannerVersion = "0.15.2";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dscanner";
+  version = dscannerVersion;
+
+  src = fetchFromGitHub {
+    owner = "dlang-community";
+    repo = "d-scanner";
+    rev = "v${dscannerVersion}";
+    hash = "sha256-TJ3aoU4q0lJdaL85LhuEJcYyZ7wOpGBwwmSz/bKnh9M=";
+    fetchSubmodules = true;
+  };
+
+  patches = [ ./makefile.diff ];
+
+  nativeBuildInputs = [ ldc ];
+
+  configurePhase = ''
+    runHook preConfigure
+    mkdir -p bin
+    printf "%s" "${dscannerVersion}" >bin/githash.txt
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    make DC=ldc2
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp bin/dscanner $out/bin
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Swiss-army knife for D source code";
+    homepage = "https://github.com/dlang-community/d-scanner";
+    license = licenses.boost;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ jtbx ];
+  };
+})
diff --git a/pkgs/development/tools/dscanner/makefile.diff b/pkgs/development/tools/dscanner/makefile.diff
new file mode 100644
index 000000000000..ebc1130437dc
--- /dev/null
+++ b/pkgs/development/tools/dscanner/makefile.diff
@@ -0,0 +1,19 @@
+--- a/makefile
++++ b/makefile
+@@ -86,7 +86,6 @@
+ 	WRITE_TO_TARGET_NAME = -o $@
+ endif
+ 
+-SHELL:=/usr/bin/env bash
+ 
+ GITHASH = bin/githash.txt
+ 
+@@ -97,7 +96,7 @@
+ $(UT_OBJ_DIR)/$(DC)/%.o: %.d
+ 	${DC} ${DC_TEST_FLAGS} ${VERSIONS} ${INCLUDE_PATHS} -c $< ${WRITE_TO_TARGET_NAME}
+ 
+-${DSCANNER_BIN}: ${GITHASH} ${OBJ_BY_DC} | ${DSCANNER_BIN_DIR}
++${DSCANNER_BIN}: ${OBJ_BY_DC} | ${DSCANNER_BIN_DIR}
+ 	${DC} ${OBJ_BY_DC} ${WRITE_TO_TARGET_NAME}
+ 
+ ${OBJ_BY_DC}: | ${OBJ_BY_DC_DIR}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9718a46468eb..67b5fb722bc8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7487,6 +7487,8 @@ with pkgs;
 
   diffutils = callPackage ../tools/text/diffutils { };
 
+  dscanner = callPackage ../development/tools/dscanner { };
+
   dsp = callPackage ../tools/audio/dsp { };
 
   dirdiff = callPackage ../tools/text/dirdiff { };
