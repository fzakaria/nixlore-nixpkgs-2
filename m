From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] robotfindskitten: migrate to by-name
Date: Thu, 14 Sep 2023 11:16:43 +0000
Message-ID: <255099.patch.19df902496b9@nixpkgs.nixlore.dev>
In-Reply-To: <255099@nixpkgs.nixlore.dev>
References: <255099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255099/commits/19df902496b9fc2b3f7553e4c5dd28eb8bd0c43b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/robotfindskitten/package.nix | 49 ++++++++++++++++++++
 pkgs/games/robotfindskitten/default.nix      | 49 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 49 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/ro/robotfindskitten/package.nix
 delete mode 100644 pkgs/games/robotfindskitten/default.nix

diff --git a/pkgs/by-name/ro/robotfindskitten/package.nix b/pkgs/by-name/ro/robotfindskitten/package.nix
new file mode 100644
index 000000000000..a955d337753e
--- /dev/null
+++ b/pkgs/by-name/ro/robotfindskitten/package.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, ncurses
+, pkg-config
+, texinfo
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "robotfindskitten";
+  version = "2.8284271.702";
+
+  src = fetchFromGitHub {
+    owner = "robotfindskitten";
+    repo = "robotfindskitten";
+    rev = finalAttrs.version;
+    hash = "sha256-z6//Yfp3BtJAtUdY05m1eKVrTdH19MvK7LZOwX5S1CM=";
+  };
+
+  outputs = [ "out" "man" "info" ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    texinfo
+  ];
+
+  buildInputs = [
+    ncurses
+  ];
+
+  makeFlags = [
+    "execgamesdir=$(out)/bin"
+  ];
+
+  postInstall = ''
+    install -Dm644 nki/vanilla.nki -t $out/share/games/robotfindskitten/
+  '';
+
+  meta = {
+    description = "Yet another zen simulation; A simple find-the-kitten game";
+    homepage = "http://robotfindskitten.org/";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "robotfindskitten";
+    maintainers = [ lib.maintainers.AndersonTorres ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/games/robotfindskitten/default.nix b/pkgs/games/robotfindskitten/default.nix
deleted file mode 100644
index a955d337753e..000000000000
--- a/pkgs/games/robotfindskitten/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, ncurses
-, pkg-config
-, texinfo
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "robotfindskitten";
-  version = "2.8284271.702";
-
-  src = fetchFromGitHub {
-    owner = "robotfindskitten";
-    repo = "robotfindskitten";
-    rev = finalAttrs.version;
-    hash = "sha256-z6//Yfp3BtJAtUdY05m1eKVrTdH19MvK7LZOwX5S1CM=";
-  };
-
-  outputs = [ "out" "man" "info" ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    texinfo
-  ];
-
-  buildInputs = [
-    ncurses
-  ];
-
-  makeFlags = [
-    "execgamesdir=$(out)/bin"
-  ];
-
-  postInstall = ''
-    install -Dm644 nki/vanilla.nki -t $out/share/games/robotfindskitten/
-  '';
-
-  meta = {
-    description = "Yet another zen simulation; A simple find-the-kitten game";
-    homepage = "http://robotfindskitten.org/";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "robotfindskitten";
-    maintainers = [ lib.maintainers.AndersonTorres ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11c1017db35b..e218eb1a4d11 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38500,8 +38500,6 @@ with pkgs;
     ncurses = ncurses5;
   };
 
-  robotfindskitten = callPackage ../games/robotfindskitten { };
-
   rocksndiamonds = callPackage ../games/rocksndiamonds { };
 
   rott = callPackage ../games/rott { SDL = SDL_compat; };
