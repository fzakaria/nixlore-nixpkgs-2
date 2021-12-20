From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] papermc-1_17_x: init at 1.17.1r399
Date: Mon, 20 Dec 2021 22:48:57 +0000
Message-ID: <151474.patch.0e4b6a5cca61@nixpkgs.nixlore.dev>
In-Reply-To: <151474@nixpkgs.nixlore.dev>
References: <151474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151474/commits/0e4b6a5cca61c3b3f2bb751011f6da50d4c8da7d
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/papermc/1.17.nix     | 40 +++++++++++++++++++++++++++++++++
 pkgs/games/papermc/default.nix  | 36 -----------------------------
 pkgs/top-level/all-packages.nix |  4 +++-
 3 files changed, 43 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/games/papermc/1.17.nix
 delete mode 100644 pkgs/games/papermc/default.nix

diff --git a/pkgs/games/papermc/1.17.nix b/pkgs/games/papermc/1.17.nix
new file mode 100644
index 000000000000..dd24e92d6368
--- /dev/null
+++ b/pkgs/games/papermc/1.17.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, fetchurl, bash, jre }:
+let
+  mcVersion = "1.17.1";
+  buildNum = "399";
+  jar = fetchurl {
+    url = "https://papermc.io/api/v2/projects/paper/versions/${mcVersion}/builds/${buildNum}/downloads/paper-${mcVersion}-${buildNum}.jar";
+    sha256 = "01374201dkzrx28phy87wji7kzjwx8bpjzv85bjl6672ziskbmpd";
+  };
+in stdenv.mkDerivation {
+  pname = "papermc";
+  version = "${mcVersion}r${buildNum}";
+
+  preferLocalBuild = true;
+
+  dontUnpack = true;
+  dontConfigure = true;
+
+  buildPhase = ''
+    cat > minecraft-server << EOF
+    #!${bash}/bin/sh
+    exec ${jre}/bin/java \$@ -jar $out/share/papermc/papermc.jar nogui
+  '';
+
+  installPhase = ''
+    install -Dm444 ${jar} $out/share/papermc/papermc.jar
+    install -Dm555 -t $out/bin minecraft-server
+  '';
+
+  meta = {
+    description = "High-performance Minecraft Server";
+    homepage    = "https://papermc.io/";
+    license     = lib.licenses.gpl3Only;
+    platforms   = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      aaronjanse
+      alexnortung
+      neonfuz
+    ];
+  };
+}
diff --git a/pkgs/games/papermc/default.nix b/pkgs/games/papermc/default.nix
deleted file mode 100644
index e1554bdcb410..000000000000
--- a/pkgs/games/papermc/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, stdenv, fetchurl, bash, jre }:
-let
-  mcVersion = "1.17.1";
-  buildNum = "399";
-  jar = fetchurl {
-    url = "https://papermc.io/api/v2/projects/paper/versions/${mcVersion}/builds/${buildNum}/downloads/paper-${mcVersion}-${buildNum}.jar";
-    sha256 = "01374201dkzrx28phy87wji7kzjwx8bpjzv85bjl6672ziskbmpd";
-  };
-in stdenv.mkDerivation {
-  pname = "papermc";
-  version = "${mcVersion}r${buildNum}";
-
-  preferLocalBuild = true;
-
-  dontUnpack = true;
-  dontConfigure = true;
-
-  buildPhase = ''
-    cat > minecraft-server << EOF
-    #!${bash}/bin/sh
-    exec ${jre}/bin/java \$@ -jar $out/share/papermc/papermc.jar nogui
-  '';
-
-  installPhase = ''
-    install -Dm444 ${jar} $out/share/papermc/papermc.jar
-    install -Dm555 -t $out/bin minecraft-server
-  '';
-
-  meta = {
-    description = "High-performance Minecraft Server";
-    homepage    = "https://papermc.io/";
-    license     = lib.licenses.gpl3Only;
-    platforms   = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ aaronjanse neonfuz ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 260e6099ef2c..3fbe6a99699b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30652,10 +30652,12 @@ with pkgs;
 
   pacvim = callPackage ../games/pacvim { };
 
-  papermc = callPackage ../games/papermc { };
+  papermc-1_17_x = callPackage ../games/papermc/1.17.nix { };
 
   papermc-1_18_x = callPackage ../games/papermc/1.18.nix { };
 
+  papermc = papermc-1_17_x; # current stable build
+
   pentobi = libsForQt5.callPackage ../games/pentobi { };
 
   performous = callPackage ../games/performous {
