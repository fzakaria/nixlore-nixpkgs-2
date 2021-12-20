From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] papermc-1_11_x: init at 1.11.2r1106
Date: Mon, 20 Dec 2021 22:49:03 +0000
Message-ID: <151474.patch.2229d5e82714@nixpkgs.nixlore.dev>
In-Reply-To: <151474@nixpkgs.nixlore.dev>
References: <151474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151474/commits/2229d5e82714e11a437d8f4ee469976b618b31cf
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this package does not work with the current minecraft-server module, however the binary does run. Thus a custom module should probablt be used to run this version
---
 pkgs/games/papermc/1.11.nix     | 47 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/games/papermc/1.11.nix

diff --git a/pkgs/games/papermc/1.11.nix b/pkgs/games/papermc/1.11.nix
new file mode 100644
index 000000000000..fcb4361f26c6
--- /dev/null
+++ b/pkgs/games/papermc/1.11.nix
@@ -0,0 +1,47 @@
+{ lib
+, stdenv
+, fetchurl
+, bash
+, adoptopenjdk-jre-hotspot-bin-13
+}:
+
+# NOTE: Does not work with the current minecraft-server module.
+let
+  mcVersion = "1.11.2";
+  buildNum = "1106";
+  jar = fetchurl {
+    url = "https://papermc.io/api/v2/projects/paper/versions/${mcVersion}/builds/${buildNum}/downloads/paper-${mcVersion}-${buildNum}.jar";
+    sha256 = "PQ9A7B+WMN/br6YmzCDCZtf7kPwiWD3BuZXn+/t2gw0=";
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
index a3b053c89297..0c4639c770bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30652,6 +30652,8 @@ with pkgs;
 
   pacvim = callPackage ../games/pacvim { };
 
+  papermc-1_11_x = callPackage ../games/papermc/1.11.nix { };
+
   papermc-1_12_x = callPackage ../games/papermc/1.12.nix { };
 
   papermc-1_13_x = callPackage ../games/papermc/1.13.nix { };
