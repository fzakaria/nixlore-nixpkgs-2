From: "Jeremy" <jtbx@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcd: init at 0.15.2
Date: Sat, 07 Oct 2023 18:52:31 +0000
Message-ID: <259612.patch.8f68d9c95d11@nixpkgs.nixlore.dev>
In-Reply-To: <259612@nixpkgs.nixlore.dev>
References: <259612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259612/commits/8f68d9c95d117a185f2e276f191c592fd9c42134
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/language-servers/dcd/default.nix    | 49 +++++++++++++++++++
 .../tools/language-servers/dcd/makefile.diff  | 23 +++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/tools/language-servers/dcd/default.nix
 create mode 100644 pkgs/development/tools/language-servers/dcd/makefile.diff

diff --git a/pkgs/development/tools/language-servers/dcd/default.nix b/pkgs/development/tools/language-servers/dcd/default.nix
new file mode 100644
index 000000000000..e8ecc47f258f
--- /dev/null
+++ b/pkgs/development/tools/language-servers/dcd/default.nix
@@ -0,0 +1,49 @@
+{ lib, stdenv, ldc, fetchFromGitHub }:
+
+let
+  dcdVersion = "0.15.2";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dcd";
+  version = dcdVersion;
+
+  src = fetchFromGitHub {
+    owner = "dlang-community";
+    repo = "dcd";
+    rev = "v${dcdVersion}";
+    hash = "sha256-c5PAUjS2+DvY1QfI+whu0bqFQl0wDUzUUtfHjRFoieA=";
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
+    printf "%s" "${dcdVersion}" >bin/githash.txt
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    make ldc
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp bin/{dcd-client,dcd-server} $out/bin
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Language server for the D programming language";
+    homepage = "https://github.com/dlang-community/DCD";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ jtbx ];
+  };
+})
diff --git a/pkgs/development/tools/language-servers/dcd/makefile.diff b/pkgs/development/tools/language-servers/dcd/makefile.diff
new file mode 100644
index 000000000000..7ff3719e9bd2
--- /dev/null
+++ b/pkgs/development/tools/language-servers/dcd/makefile.diff
@@ -0,0 +1,23 @@
+--- a/makefile
++++ b/makefile
+@@ -10,7 +10,6 @@
+ DPARSE_DIR := libdparse
+ DSYMBOL_DIR := dsymbol
+ 
+-SHELL:=/bin/bash
+ 
+ githash:
+ 	@mkdir -p bin
+@@ -130,10 +130,10 @@
+ 	mkdir -p bin
+ 	${GDC} ${SERVER_SRC} ${GDC_SERVER_FLAGS}
+ 
+-ldcclient: githash
++ldcclient:
+ 	${LDC} ${CLIENT_SRC} ${LDC_CLIENT_FLAGS} -oq -of=bin/dcd-client
+ 
+-ldcserver: githash
++ldcserver:
+ 	${LDC} $(LDC_SERVER_FLAGS) ${SERVER_SRC} -oq -of=bin/dcd-server
+ 
+ test: debugserver dmdclient
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9718a46468eb..deca4af1d96a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7352,6 +7352,8 @@ with pkgs;
 
   dbench = callPackage ../development/tools/misc/dbench { };
 
+  dcd = callPackage ../development/tools/language-servers/dcd { };
+
   dclxvi = callPackage ../development/libraries/dclxvi { };
 
   dconf2nix = callPackage ../development/tools/haskell/dconf2nix { };
