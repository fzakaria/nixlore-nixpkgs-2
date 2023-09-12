From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] trealla: migrate to by-name hierarchy
Date: Tue, 12 Sep 2023 01:25:47 +0000
Message-ID: <254648.patch.e534654caed7@nixpkgs.nixlore.dev>
In-Reply-To: <254648@nixpkgs.nixlore.dev>
References: <254648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254648/commits/e534654caed7a8f9585acbd047356dbfbb3d4f4c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trealla/package.nix           | 94 +++++++++++++++++++
 .../interpreters/trealla/default.nix          | 94 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 94 insertions(+), 96 deletions(-)
 create mode 100644 pkgs/by-name/tr/trealla/package.nix
 delete mode 100644 pkgs/development/interpreters/trealla/default.nix

diff --git a/pkgs/by-name/tr/trealla/package.nix b/pkgs/by-name/tr/trealla/package.nix
new file mode 100644
index 000000000000..34b722d9dcf9
--- /dev/null
+++ b/pkgs/by-name/tr/trealla/package.nix
@@ -0,0 +1,94 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, libffi
+, openssl
+, readline
+, valgrind
+, xxd
+, gitUpdater
+, checkLeaks ? false
+, enableFFI ? true
+, enableSSL ? true
+, enableThreads ? true
+, lineEditingLibrary ? "isocline"
+}:
+
+assert lib.elem lineEditingLibrary [ "isocline" "readline" ];
+stdenv.mkDerivation (finalAttrs: {
+  pname = "trealla";
+  version = "2.25.2";
+
+  src = fetchFromGitHub {
+    owner = "trealla-prolog";
+    repo = "trealla";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-3NBrJFSTcjftvTYn26SMeU2HtR81J2qlDAwAZRdis4M=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace '-I/usr/local/include' "" \
+      --replace '-L/usr/local/lib' "" \
+      --replace 'GIT_VERSION :=' 'GIT_VERSION ?='
+  '';
+
+  nativeBuildInputs = [
+    xxd
+  ];
+
+  buildInputs =
+    lib.optional enableFFI libffi
+    ++ lib.optional enableSSL openssl
+    ++ lib.optional (lineEditingLibrary == "readline") readline;
+
+  nativeCheckInputs = lib.optionals finalAttrs.doCheck [ valgrind ];
+
+  strictDeps = true;
+
+  makeFlags = [
+    "GIT_VERSION=\"v${finalAttrs.version}\""
+  ]
+  ++ lib.optional (lineEditingLibrary == "isocline") "ISOCLINE=1"
+  ++ lib.optional (!enableFFI) "NOFFI=1"
+  ++ lib.optional (!enableSSL) "NOSSL=1"
+  ++ lib.optional enableThreads "THREADS=1";
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 -t $out/bin tpl
+    runHook postInstall
+  '';
+
+  doCheck = !valgrind.meta.broken;
+
+  checkFlags = [
+    "test"
+  ] ++ lib.optional checkLeaks "leaks";
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    homepage = "https://trealla-prolog.github.io/trealla/";
+    description = "A compact, efficient Prolog interpreter written in ANSI C";
+    longDescription = ''
+      Trealla is a compact, efficient Prolog interpreter with ISO Prolog
+      aspirations.
+      Trealla is not WAM-based. It uses tree-walking, structure-sharing and
+      deep-binding. Source is byte-code compiled to an AST that is interpreted
+      at runtime. The intent and continued aim of Trealla is to be a small,
+      easily ported, Prolog core.
+      The name Trealla comes from the Liaden Universe books by Lee & Miller
+      (where it doesn't seem to mean anything) and also a reference to the
+      Trealla region of Western Australia.
+    '';
+    changelog = "https://github.com/trealla-prolog/trealla/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ siraben AndersonTorres ];
+    mainProgram = "tpl";
+    platforms = lib.platforms.all;
+    broken = stdenv.isDarwin && stdenv.isx86_64;
+  };
+})
diff --git a/pkgs/development/interpreters/trealla/default.nix b/pkgs/development/interpreters/trealla/default.nix
deleted file mode 100644
index 34b722d9dcf9..000000000000
--- a/pkgs/development/interpreters/trealla/default.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, libffi
-, openssl
-, readline
-, valgrind
-, xxd
-, gitUpdater
-, checkLeaks ? false
-, enableFFI ? true
-, enableSSL ? true
-, enableThreads ? true
-, lineEditingLibrary ? "isocline"
-}:
-
-assert lib.elem lineEditingLibrary [ "isocline" "readline" ];
-stdenv.mkDerivation (finalAttrs: {
-  pname = "trealla";
-  version = "2.25.2";
-
-  src = fetchFromGitHub {
-    owner = "trealla-prolog";
-    repo = "trealla";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-3NBrJFSTcjftvTYn26SMeU2HtR81J2qlDAwAZRdis4M=";
-  };
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace '-I/usr/local/include' "" \
-      --replace '-L/usr/local/lib' "" \
-      --replace 'GIT_VERSION :=' 'GIT_VERSION ?='
-  '';
-
-  nativeBuildInputs = [
-    xxd
-  ];
-
-  buildInputs =
-    lib.optional enableFFI libffi
-    ++ lib.optional enableSSL openssl
-    ++ lib.optional (lineEditingLibrary == "readline") readline;
-
-  nativeCheckInputs = lib.optionals finalAttrs.doCheck [ valgrind ];
-
-  strictDeps = true;
-
-  makeFlags = [
-    "GIT_VERSION=\"v${finalAttrs.version}\""
-  ]
-  ++ lib.optional (lineEditingLibrary == "isocline") "ISOCLINE=1"
-  ++ lib.optional (!enableFFI) "NOFFI=1"
-  ++ lib.optional (!enableSSL) "NOSSL=1"
-  ++ lib.optional enableThreads "THREADS=1";
-
-  enableParallelBuilding = true;
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm755 -t $out/bin tpl
-    runHook postInstall
-  '';
-
-  doCheck = !valgrind.meta.broken;
-
-  checkFlags = [
-    "test"
-  ] ++ lib.optional checkLeaks "leaks";
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = {
-    homepage = "https://trealla-prolog.github.io/trealla/";
-    description = "A compact, efficient Prolog interpreter written in ANSI C";
-    longDescription = ''
-      Trealla is a compact, efficient Prolog interpreter with ISO Prolog
-      aspirations.
-      Trealla is not WAM-based. It uses tree-walking, structure-sharing and
-      deep-binding. Source is byte-code compiled to an AST that is interpreted
-      at runtime. The intent and continued aim of Trealla is to be a small,
-      easily ported, Prolog core.
-      The name Trealla comes from the Liaden Universe books by Lee & Miller
-      (where it doesn't seem to mean anything) and also a reference to the
-      Trealla region of Western Australia.
-    '';
-    changelog = "https://github.com/trealla-prolog/trealla/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ siraben AndersonTorres ];
-    mainProgram = "tpl";
-    platforms = lib.platforms.all;
-    broken = stdenv.isDarwin && stdenv.isx86_64;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c950100c03ba..57b932505de4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18311,8 +18311,6 @@ with pkgs;
 
   eltclsh = callPackage ../development/tools/eltclsh { };
 
-  trealla = callPackage ../development/interpreters/trealla { };
-
   waagent = callPackage ../applications/networking/cluster/waagent { };
 
   wapm-cli = callPackage ../tools/package-management/wapm/cli {
