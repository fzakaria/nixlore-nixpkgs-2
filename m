From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] papermc-1_18_x: init at 1.18.1r83
Date: Mon, 20 Dec 2021 22:48:56 +0000
Message-ID: <151474.patch.7013749eaaad@nixpkgs.nixlore.dev>
In-Reply-To: <151474@nixpkgs.nixlore.dev>
References: <151474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151474/commits/7013749eaaadbeb761b3a0508404777e8796dd80
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit relates to issue #140499
---
 pkgs/games/papermc/1.18.nix     | 40 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/games/papermc/1.18.nix

diff --git a/pkgs/games/papermc/1.18.nix b/pkgs/games/papermc/1.18.nix
new file mode 100644
index 000000000000..2fb91e98748f
--- /dev/null
+++ b/pkgs/games/papermc/1.18.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, fetchurl, bash, jre }:
+let
+  mcVersion = "1.18.1";
+  buildNum = "83";
+  jar = fetchurl {
+    url = "https://papermc.io/api/v2/projects/paper/versions/${mcVersion}/builds/${buildNum}/downloads/paper-${mcVersion}-${buildNum}.jar";
+    sha256 = "EPMYtdGettQfQQbje3xbrAmV6P361hti5o9zm71DkcA=";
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90c38df0f978..260e6099ef2c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30654,6 +30654,8 @@ with pkgs;
 
   papermc = callPackage ../games/papermc { };
 
+  papermc-1_18_x = callPackage ../games/papermc/1.18.nix { };
+
   pentobi = libsForQt5.callPackage ../games/pentobi { };
 
   performous = callPackage ../games/performous {
