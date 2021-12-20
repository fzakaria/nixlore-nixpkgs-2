From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] papermc-1_10_x: init at 1.10.2r918
Date: Mon, 20 Dec 2021 22:49:04 +0000
Message-ID: <151474.patch.d02789754d76@nixpkgs.nixlore.dev>
In-Reply-To: <151474@nixpkgs.nixlore.dev>
References: <151474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151474/commits/d02789754d76a5a9f2f4c6979d13907745b5b8b0
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package does not seem to work with the current minecraft-server module.
---
 pkgs/games/papermc/1.10.nix     | 46 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/games/papermc/1.10.nix

diff --git a/pkgs/games/papermc/1.10.nix b/pkgs/games/papermc/1.10.nix
new file mode 100644
index 000000000000..f62394562ff9
--- /dev/null
+++ b/pkgs/games/papermc/1.10.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, fetchurl
+, bash
+, adoptopenjdk-jre-hotspot-bin-13
+}:
+
+let
+  mcVersion = "1.10.2";
+  buildNum = "918";
+  jar = fetchurl {
+    url = "https://papermc.io/api/v2/projects/paper/versions/${mcVersion}/builds/${buildNum}/downloads/paper-${mcVersion}-${buildNum}.jar";
+    sha256 = "gzVNJKIrYmXnbAibPRelaKu0RsDM0SwkUvXhSEErFsI=";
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
index 0c4639c770bd..effb94be3ca5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30652,6 +30652,8 @@ with pkgs;
 
   pacvim = callPackage ../games/pacvim { };
 
+  papermc-1_10_x = callPackage ../games/papermc/1.10.nix { };
+
   papermc-1_11_x = callPackage ../games/papermc/1.11.nix { };
 
   papermc-1_12_x = callPackage ../games/papermc/1.12.nix { };
