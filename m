From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] papermc-1_13_x: init at 1.13.2r657
Date: Mon, 20 Dec 2021 22:49:01 +0000
Message-ID: <151474.patch.b2c031789809@nixpkgs.nixlore.dev>
In-Reply-To: <151474@nixpkgs.nixlore.dev>
References: <151474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151474/commits/b2c031789809f1453ce181ccd6843943eea76408
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/papermc/1.13.nix     | 46 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/games/papermc/1.13.nix

diff --git a/pkgs/games/papermc/1.13.nix b/pkgs/games/papermc/1.13.nix
new file mode 100644
index 000000000000..09e36e4375c8
--- /dev/null
+++ b/pkgs/games/papermc/1.13.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, fetchurl
+, bash
+, adoptopenjdk-jre-hotspot-bin-13
+}:
+
+let
+  mcVersion = "1.13.2";
+  buildNum = "657";
+  jar = fetchurl {
+    url = "https://papermc.io/api/v2/projects/paper/versions/${mcVersion}/builds/${buildNum}/downloads/paper-${mcVersion}-${buildNum}.jar";
+    sha256 = "Eego0FZat2oKDhgMBWNkqV3kSVjP1qavP5sdxwsD6c0=";
+  };
+  jre = adoptopenjdk-jre-hotspot-bin-13;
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
+      alexnortung
+    ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 884c6d289c52..d61c33b7de24 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30652,6 +30652,8 @@ with pkgs;
 
   pacvim = callPackage ../games/pacvim { };
 
+  papermc-1_13_x = callPackage ../games/papermc/1.13.nix { };
+
   papermc-1_14_x = callPackage ../games/papermc/1.14.nix { };
 
   papermc-1_15_x = callPackage ../games/papermc/1.15.nix { };
