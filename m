From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scdoc: migrate to by-name
Date: Fri, 06 Oct 2023 00:50:47 +0000
Message-ID: <259288.patch.4a746284e60c@nixpkgs.nixlore.dev>
In-Reply-To: <259288@nixpkgs.nixlore.dev>
References: <259288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259288/commits/4a746284e60cb86d5b51eb763a713c89437b9afe
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scdoc/package.nix        | 42 ++++++++++++++++++++++++
 pkgs/tools/typesetting/scdoc/default.nix | 42 ------------------------
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 42 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/sc/scdoc/package.nix
 delete mode 100644 pkgs/tools/typesetting/scdoc/default.nix

diff --git a/pkgs/by-name/sc/scdoc/package.nix b/pkgs/by-name/sc/scdoc/package.nix
new file mode 100644
index 000000000000..7ab2a82ed320
--- /dev/null
+++ b/pkgs/by-name/sc/scdoc/package.nix
@@ -0,0 +1,42 @@
+{ lib
+, stdenv
+, fetchFromSourcehut
+, buildPackages
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "scdoc";
+  version = "1.11.2";
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = "scdoc";
+    rev = finalAttrs.version;
+    hash = "sha256-2NVC+1in1Yt6/XGcHXP+V4AAz8xW/hSq9ctF/Frdgh0=";
+  };
+
+  outputs = [ "out" "man" "dev" ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace "-static" ""
+  '';
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "HOST_SCDOC=${lib.getExe buildPackages.scdoc}"
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "A simple man page generator written in C99 for POSIX systems";
+    homepage = "https://git.sr.ht/~sircmpwn/scdoc";
+    changelog = "https://git.sr.ht/~sircmpwn/scdoc/refs/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ primeos AndersonTorres ];
+    platforms = lib.platforms.unix;
+    mainProgram = "scdoc";
+  };
+})
diff --git a/pkgs/tools/typesetting/scdoc/default.nix b/pkgs/tools/typesetting/scdoc/default.nix
deleted file mode 100644
index 7ab2a82ed320..000000000000
--- a/pkgs/tools/typesetting/scdoc/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ lib
-, stdenv
-, fetchFromSourcehut
-, buildPackages
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "scdoc";
-  version = "1.11.2";
-
-  src = fetchFromSourcehut {
-    owner = "~sircmpwn";
-    repo = "scdoc";
-    rev = finalAttrs.version;
-    hash = "sha256-2NVC+1in1Yt6/XGcHXP+V4AAz8xW/hSq9ctF/Frdgh0=";
-  };
-
-  outputs = [ "out" "man" "dev" ];
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace "-static" ""
-  '';
-
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    "HOST_SCDOC=${lib.getExe buildPackages.scdoc}"
-  ];
-
-  doCheck = true;
-
-  meta = {
-    description = "A simple man page generator written in C99 for POSIX systems";
-    homepage = "https://git.sr.ht/~sircmpwn/scdoc";
-    changelog = "https://git.sr.ht/~sircmpwn/scdoc/refs/${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ primeos AndersonTorres ];
-    platforms = lib.platforms.unix;
-    mainProgram = "scdoc";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index faa6d3e35a8c..d64a78ceacfa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12988,8 +12988,6 @@ with pkgs;
 
   scdl = callPackage ../tools/misc/scdl { };
 
-  scdoc = callPackage ../tools/typesetting/scdoc { };
-
   scorecard = callPackage ../tools/security/scorecard { };
 
   scream = callPackage ../applications/audio/scream { };
