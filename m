From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] enyo-launcher: move to games/doom-ports
Date: Mon, 01 May 2023 19:28:53 +0000
Message-ID: <229348.patch.ab9735e127da@nixpkgs.nixlore.dev>
In-Reply-To: <229348@nixpkgs.nixlore.dev>
References: <229348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229348/commits/ab9735e127da0b9b7a307981084969a812913d38
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doom-ports/enyo-launcher/default.nix      | 25 +++++++++++++++++++
 pkgs/games/enyo-launcher/default.nix          | 25 -------------------
 pkgs/top-level/all-packages.nix               |  4 +--
 3 files changed, 27 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/games/doom-ports/enyo-launcher/default.nix
 delete mode 100644 pkgs/games/enyo-launcher/default.nix

diff --git a/pkgs/games/doom-ports/enyo-launcher/default.nix b/pkgs/games/doom-ports/enyo-launcher/default.nix
new file mode 100644
index 000000000000..170777cf5a35
--- /dev/null
+++ b/pkgs/games/doom-ports/enyo-launcher/default.nix
@@ -0,0 +1,25 @@
+{ mkDerivation, lib, fetchFromGitLab, cmake, qtbase }:
+
+mkDerivation rec {
+  pname = "enyo-launcher";
+  version = "2.0.5";
+
+  src = fetchFromGitLab {
+    owner = "sdcofer70";
+    repo = "enyo-launcher";
+    rev = version;
+    sha256 = "sha256-qdVP5QN2t0GK4VBWuFGrnRfgamQDZGRjwaAe6TIK604=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ qtbase ];
+
+  meta = {
+    homepage = "https://gitlab.com/sdcofer70/enyo-launcher";
+    description = "Frontend for Doom engines";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.usrfriendly ];
+  };
+}
diff --git a/pkgs/games/enyo-launcher/default.nix b/pkgs/games/enyo-launcher/default.nix
deleted file mode 100644
index 170777cf5a35..000000000000
--- a/pkgs/games/enyo-launcher/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ mkDerivation, lib, fetchFromGitLab, cmake, qtbase }:
-
-mkDerivation rec {
-  pname = "enyo-launcher";
-  version = "2.0.5";
-
-  src = fetchFromGitLab {
-    owner = "sdcofer70";
-    repo = "enyo-launcher";
-    rev = version;
-    sha256 = "sha256-qdVP5QN2t0GK4VBWuFGrnRfgamQDZGRjwaAe6TIK604=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [ qtbase ];
-
-  meta = {
-    homepage = "https://gitlab.com/sdcofer70/enyo-launcher";
-    description = "Frontend for Doom engines";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.usrfriendly ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 949b6953abfb..ae1405ebba16 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35751,6 +35751,8 @@ with pkgs;
 
   crispyDoom = callPackage ../games/doom-ports/crispy-doom { };
 
+  enyo-launcher = libsForQt5.callPackage ../games/doom-ports/enyo-launcher { };
+
   ### GAMES/LGAMES
 
   barrage = callPackage ../games/lgames/barrage { };
@@ -36037,8 +36039,6 @@ with pkgs;
 
   endless-sky = callPackage ../games/endless-sky { };
 
-  enyo-launcher = libsForQt5.callPackage ../games/enyo-launcher { };
-
   eternity = callPackage ../games/eternity-engine { };
 
   extremetuxracer = callPackage ../games/extremetuxracer {
