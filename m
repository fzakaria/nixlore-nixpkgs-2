From: "IvarWithoutBones" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] amidst: move to pkgs/tools/games/minecraft
Date: Fri, 09 Jul 2021 01:22:27 +0000
Message-ID: <129708.patch.a967c845c54d@nixpkgs.nixlore.dev>
In-Reply-To: <129708@nixpkgs.nixlore.dev>
References: <129708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129708/commits/a967c845c54de472283d47410679fcad9648ce7b
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/amidst/default.nix           | 34 -------------------
 pkgs/tools/games/minecraft/amidst/default.nix | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 35 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/tools/games/amidst/default.nix
 create mode 100644 pkgs/tools/games/minecraft/amidst/default.nix

diff --git a/pkgs/tools/games/amidst/default.nix b/pkgs/tools/games/amidst/default.nix
deleted file mode 100644
index 8ec65a1dd391..000000000000
--- a/pkgs/tools/games/amidst/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, makeWrapper
-, jre }:
-
-stdenv.mkDerivation rec {
-  pname = "amidst";
-  version = "4.7";
-
-  src = fetchurl { # TODO: Compile from src
-    url = "https://github.com/toolbox4minecraft/amidst/releases/download/v${version}/amidst-v${lib.replaceStrings [ "." ] [ "-" ] version}.jar";
-    sha256 = "sha256-oecRjD7JUuvFym8N/hSE5cbAFQojS6yxOuxpwWRlW9M=";
-  };
-
-  dontUnpack = true;
-
-  nativeBuildInputs = [ jre makeWrapper ];
-
-  installPhase = ''
-    mkdir -p $out/{bin,lib/amidst}
-    cp $src $out/lib/amidst/amidst.jar
-    makeWrapper ${jre}/bin/java $out/bin/amidst \
-      --add-flags "-jar $out/lib/amidst/amidst.jar"
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/toolbox4minecraft/amidst";
-    description = "Advanced Minecraft Interface and Data/Structure Tracking";
-    license = licenses.gpl3Only;
-    maintainers = [ maintainers.ivar ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/tools/games/minecraft/amidst/default.nix b/pkgs/tools/games/minecraft/amidst/default.nix
new file mode 100644
index 000000000000..8ec65a1dd391
--- /dev/null
+++ b/pkgs/tools/games/minecraft/amidst/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, stdenv
+, fetchurl
+, makeWrapper
+, jre }:
+
+stdenv.mkDerivation rec {
+  pname = "amidst";
+  version = "4.7";
+
+  src = fetchurl { # TODO: Compile from src
+    url = "https://github.com/toolbox4minecraft/amidst/releases/download/v${version}/amidst-v${lib.replaceStrings [ "." ] [ "-" ] version}.jar";
+    sha256 = "sha256-oecRjD7JUuvFym8N/hSE5cbAFQojS6yxOuxpwWRlW9M=";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ jre makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/{bin,lib/amidst}
+    cp $src $out/lib/amidst/amidst.jar
+    makeWrapper ${jre}/bin/java $out/bin/amidst \
+      --add-flags "-jar $out/lib/amidst/amidst.jar"
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/toolbox4minecraft/amidst";
+    description = "Advanced Minecraft Interface and Data/Structure Tracking";
+    license = licenses.gpl3Only;
+    maintainers = [ maintainers.ivar ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5afb6fa3f613..a5ed2e12b32d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -863,7 +863,7 @@ in
 
   auditwheel = callPackage ../tools/package-management/auditwheel { };
 
-  amidst = callPackage ../tools/games/amidst { };
+  amidst = callPackage ../tools/games/minecraft/amidst { };
 
   gamemode = callPackage ../tools/games/gamemode {
     libgamemode32 = pkgsi686Linux.gamemode.lib;
