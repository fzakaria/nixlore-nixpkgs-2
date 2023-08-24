From: "Robin Mattheussen" <me@romatthe.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gambatte: move package to emulators
Date: Thu, 24 Aug 2023 00:07:36 +0000
Message-ID: <251064.patch.b81d9562fd3b@nixpkgs.nixlore.dev>
In-Reply-To: <251064@nixpkgs.nixlore.dev>
References: <251064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251064/commits/b81d9562fd3b7e54d45bccefd92f7dd0b96f01cf
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/gambatte/default.nix            | 34 +++++++++++++++++++
 .../emulators/gambatte/fix-scons-paths.patch  | 15 ++++++++
 pkgs/games/gambatte/default.nix               | 34 -------------------
 pkgs/games/gambatte/fix-scons-paths.patch     | 15 --------
 pkgs/top-level/all-packages.nix               |  4 +--
 5 files changed, 51 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/applications/emulators/gambatte/default.nix
 create mode 100644 pkgs/applications/emulators/gambatte/fix-scons-paths.patch
 delete mode 100644 pkgs/games/gambatte/default.nix
 delete mode 100644 pkgs/games/gambatte/fix-scons-paths.patch

diff --git a/pkgs/applications/emulators/gambatte/default.nix b/pkgs/applications/emulators/gambatte/default.nix
new file mode 100644
index 0000000000000..07aad4a5b604f
--- /dev/null
+++ b/pkgs/applications/emulators/gambatte/default.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, fetchFromGitHub, scons, qt4, alsa-lib }:
+
+stdenv.mkDerivation {
+  pname = "gambatte";
+  version = "2020-03-14";
+
+  src = fetchFromGitHub {
+    owner = "sinamas";
+    repo = "gambatte";
+    rev = "56e3371151b5ee86dcdcf4868324ebc6de220bc9";
+    sha256 = "0cc6zcvxpvi5hgcssb1zy0fkj9nk7n0d2xm88a4v05kpm5zw7sh2";
+  };
+
+  buildInputs = [ scons qt4 alsa-lib ];
+
+  patches = [ ./fix-scons-paths.patch ];
+
+  buildPhase = ''
+    ./build_qt.sh
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp gambatte_qt/bin/gambatte_qt $out/bin/
+  '';
+
+  meta = with lib; {
+    description = "Portable, open-source Game Boy Color emulator";
+    homepage = "https://github.com/sinamas/gambatte";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.dezgeg ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/applications/emulators/gambatte/fix-scons-paths.patch b/pkgs/applications/emulators/gambatte/fix-scons-paths.patch
new file mode 100644
index 0000000000000..ea10ee4163b42
--- /dev/null
+++ b/pkgs/applications/emulators/gambatte/fix-scons-paths.patch
@@ -0,0 +1,15 @@
+diff --git a/libgambatte/SConstruct b/libgambatte/SConstruct
+index e882514..87e1eaa 100644
+--- a/libgambatte/SConstruct
++++ b/libgambatte/SConstruct
+@@ -5,7 +5,9 @@ vars = Variables()
+ vars.Add('CC')
+ vars.Add('CXX')
+ 
+-env = Environment(CPPPATH = ['src', 'include', '../common'],
++import os
++env = Environment(ENV = os.environ,
++                  CPPPATH = ['src', 'include', '../common'],
+                   CFLAGS = global_cflags + global_defines,
+                   CXXFLAGS = global_cxxflags + global_defines,
+                   variables = vars)
diff --git a/pkgs/games/gambatte/default.nix b/pkgs/games/gambatte/default.nix
deleted file mode 100644
index 07aad4a5b604f..0000000000000
--- a/pkgs/games/gambatte/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, scons, qt4, alsa-lib }:
-
-stdenv.mkDerivation {
-  pname = "gambatte";
-  version = "2020-03-14";
-
-  src = fetchFromGitHub {
-    owner = "sinamas";
-    repo = "gambatte";
-    rev = "56e3371151b5ee86dcdcf4868324ebc6de220bc9";
-    sha256 = "0cc6zcvxpvi5hgcssb1zy0fkj9nk7n0d2xm88a4v05kpm5zw7sh2";
-  };
-
-  buildInputs = [ scons qt4 alsa-lib ];
-
-  patches = [ ./fix-scons-paths.patch ];
-
-  buildPhase = ''
-    ./build_qt.sh
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp gambatte_qt/bin/gambatte_qt $out/bin/
-  '';
-
-  meta = with lib; {
-    description = "Portable, open-source Game Boy Color emulator";
-    homepage = "https://github.com/sinamas/gambatte";
-    license = licenses.gpl2;
-    maintainers = [ maintainers.dezgeg ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/games/gambatte/fix-scons-paths.patch b/pkgs/games/gambatte/fix-scons-paths.patch
deleted file mode 100644
index ea10ee4163b42..0000000000000
--- a/pkgs/games/gambatte/fix-scons-paths.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/libgambatte/SConstruct b/libgambatte/SConstruct
-index e882514..87e1eaa 100644
---- a/libgambatte/SConstruct
-+++ b/libgambatte/SConstruct
-@@ -5,7 +5,9 @@ vars = Variables()
- vars.Add('CC')
- vars.Add('CXX')
- 
--env = Environment(CPPPATH = ['src', 'include', '../common'],
-+import os
-+env = Environment(ENV = os.environ,
-+                  CPPPATH = ['src', 'include', '../common'],
-                   CFLAGS = global_cflags + global_defines,
-                   CXXFLAGS = global_cxxflags + global_defines,
-                   variables = vars)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04b37e0ed205d..15a63b3729ea4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2588,6 +2588,8 @@ with pkgs;
 
   g810-led = callPackage ../misc/g810-led { };
 
+  gambatte = callPackage ../applications/emulators/gambatte { };
+
   gcdemu = callPackage ../applications/emulators/cdemu/gui.nix { };
 
   gensgs = pkgsi686Linux.callPackage ../applications/emulators/gens-gs { };
@@ -37808,8 +37810,6 @@ with pkgs;
 
   galaxis = callPackage ../games/galaxis { };
 
-  gambatte = callPackage ../games/gambatte { };
-
   gambit-chess = callPackage ../games/gambit { };
 
   garden-of-coloured-lights = callPackage ../games/garden-of-coloured-lights { allegro = allegro4; };
