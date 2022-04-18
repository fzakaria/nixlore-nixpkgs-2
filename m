From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lbreakout2: move to lgames/ subdir
Date: Mon, 18 Apr 2022 04:08:32 +0000
Message-ID: <169158.patch.35ea9f1a6fc3@nixpkgs.nixlore.dev>
In-Reply-To: <169158@nixpkgs.nixlore.dev>
References: <169158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169158/commits/35ea9f1a6fc3cef6d1c1ddefdc8a608ffab75b6c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/lbreakout2/default.nix        | 21 ---------------------
 pkgs/games/lgames/lbreakout2/default.nix | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +-
 3 files changed, 22 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/games/lbreakout2/default.nix
 create mode 100644 pkgs/games/lgames/lbreakout2/default.nix

diff --git a/pkgs/games/lbreakout2/default.nix b/pkgs/games/lbreakout2/default.nix
deleted file mode 100644
index 818cd31fa59a..000000000000
--- a/pkgs/games/lbreakout2/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ lib, stdenv, fetchurl, SDL, SDL_mixer, zlib, libpng, libintl }:
-
-stdenv.mkDerivation rec {
-  pname = "lbreakout2";
-  version = "2.6.5";
-  buildInputs = [ SDL SDL_mixer zlib libpng libintl ];
-
-  src = fetchurl {
-    url = "mirror://sourceforge/lgames/${pname}-${version}.tar.gz";
-    sha256 = "0vwdlyvh7c4y80q5vp7fyfpzbqk9lq3w8pvavi139njkalbxc14i";
-  };
-
-  meta = with lib; {
-    description = "Breakout clone from the LGames series";
-    homepage = "http://lgames.sourceforge.net/LBreakout2/";
-    license = licenses.gpl2;
-    maintainers = [ maintainers.ciil ];
-    platforms = platforms.unix;
-    hydraPlatforms = lib.platforms.linux; # sdl-config times out on darwin
-  };
-}
diff --git a/pkgs/games/lgames/lbreakout2/default.nix b/pkgs/games/lgames/lbreakout2/default.nix
new file mode 100644
index 000000000000..818cd31fa59a
--- /dev/null
+++ b/pkgs/games/lgames/lbreakout2/default.nix
@@ -0,0 +1,21 @@
+{ lib, stdenv, fetchurl, SDL, SDL_mixer, zlib, libpng, libintl }:
+
+stdenv.mkDerivation rec {
+  pname = "lbreakout2";
+  version = "2.6.5";
+  buildInputs = [ SDL SDL_mixer zlib libpng libintl ];
+
+  src = fetchurl {
+    url = "mirror://sourceforge/lgames/${pname}-${version}.tar.gz";
+    sha256 = "0vwdlyvh7c4y80q5vp7fyfpzbqk9lq3w8pvavi139njkalbxc14i";
+  };
+
+  meta = with lib; {
+    description = "Breakout clone from the LGames series";
+    homepage = "http://lgames.sourceforge.net/LBreakout2/";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.ciil ];
+    platforms = platforms.unix;
+    hydraPlatforms = lib.platforms.linux; # sdl-config times out on darwin
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04569a758d61..b28f485e1615 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30941,7 +30941,7 @@ with pkgs;
 
   keeperrl = callPackage ../games/keeperrl { };
 
-  lbreakout2 = callPackage ../games/lbreakout2 { };
+  lbreakout2 = callPackage ../games/lgames/lbreakout2 { };
 
   ltris = callPackage ../games/ltris { };
 
