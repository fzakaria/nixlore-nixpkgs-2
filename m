From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] sound-of-sorting: update
Date: Sun, 10 Sep 2023 14:21:08 +0000
Message-ID: <254417.patch.546bf6b30425@nixpkgs.nixlore.dev>
In-Reply-To: <254417@nixpkgs.nixlore.dev>
References: <254417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254417/commits/546bf6b304257f19090e3a9d423d29d00254adb0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add meta.mainProgram
- migrate to by-name
---
 pkgs/by-name/so/sound-of-sorting/package.nix | 41 ++++++++++++++++++++
 pkgs/misc/sound-of-sorting/default.nix       | 38 ------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 41 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/so/sound-of-sorting/package.nix
 delete mode 100644 pkgs/misc/sound-of-sorting/default.nix

diff --git a/pkgs/by-name/so/sound-of-sorting/package.nix b/pkgs/by-name/so/sound-of-sorting/package.nix
new file mode 100644
index 000000000000..c6cb6e6a1cf9
--- /dev/null
+++ b/pkgs/by-name/so/sound-of-sorting/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkg-config
+, SDL2
+, wxGTK32
+, darwin
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sound-of-sorting";
+  version = "0.6.5-unstable-2022-10-12";
+
+  src = fetchFromGitHub {
+    owner = "bingmann";
+    repo = "sound-of-sorting";
+    rev = "5cfcaf752593c8cbcf52555dd22745599a7d8b1b";
+    hash = "sha256-cBrTvFoz6WZIsh5qPPiWxQ338Z0OfcIefiI8CZF6nn8=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    wxGTK32
+    SDL2
+  ]
+  ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Cocoa
+  ];
+
+  meta = {
+    description = "Audibilization and Visualization of Sorting Algorithms";
+    homepage = "https://panthema.net/2013/sound-of-sorting/";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "sound-of-sorting";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    inherit (SDL2.meta) platforms;
+  };
+})
diff --git a/pkgs/misc/sound-of-sorting/default.nix b/pkgs/misc/sound-of-sorting/default.nix
deleted file mode 100644
index 23529f6b0a18..000000000000
--- a/pkgs/misc/sound-of-sorting/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, pkg-config
-, SDL2
-, wxGTK32
-, darwin
-}:
-
-stdenv.mkDerivation {
-  pname = "sound-of-sorting";
-  version = "unstable-2022-10-12";
-
-  src = fetchFromGitHub {
-    owner = "bingmann";
-    repo = "sound-of-sorting";
-    rev = "5cfcaf752593c8cbcf52555dd22745599a7d8b1b";
-    hash = "sha256-cBrTvFoz6WZIsh5qPPiWxQ338Z0OfcIefiI8CZF6nn8=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    wxGTK32
-    SDL2
-  ]
-  ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Cocoa ;
-
-  meta = {
-    description = "Audibilization and Visualization of Sorting Algorithms";
-    homepage = "https://panthema.net/2013/sound-of-sorting/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17c1ff17d383..959929351dc4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41109,8 +41109,6 @@ with pkgs;
 
   soundmodem = callPackage ../applications/radio/soundmodem { };
 
-  sound-of-sorting = callPackage ../misc/sound-of-sorting { };
-
   sourceAndTags = callPackage ../misc/source-and-tags {
     hasktags = haskellPackages.hasktags;
   };
