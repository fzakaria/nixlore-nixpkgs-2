From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] papermc-1_16_x: init at 1.16.5r794
Date: Mon, 20 Dec 2021 22:48:58 +0000
Message-ID: <151474.patch.f7b4bb49df25@nixpkgs.nixlore.dev>
In-Reply-To: <151474@nixpkgs.nixlore.dev>
References: <151474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151474/commits/f7b4bb49df252c96ebfadd444d9b2bc96f5513f2
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/papermc/1.16.nix     | 45 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/games/papermc/1.16.nix

diff --git a/pkgs/games/papermc/1.16.nix b/pkgs/games/papermc/1.16.nix
new file mode 100644
index 000000000000..9b6157a09ee8
--- /dev/null
+++ b/pkgs/games/papermc/1.16.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, fetchurl
+, bash
+, adoptopenjdk-jre-hotspot-bin-16
+}:
+
+let
+  mcVersion = "1.16.5";
+  buildNum = "794";
+  jar = fetchurl {
+    url = "https://papermc.io/api/v2/projects/paper/versions/${mcVersion}/builds/${buildNum}/downloads/paper-${mcVersion}-${buildNum}.jar";
+    sha256 = "5n2khR0IzeN4qyuJvliEkjjDAzUe0kghgamcLCtIknY=";
+  };
+  jre = adoptopenjdk-jre-hotspot-bin-16;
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3fbe6a99699b..02421a114e1c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30652,6 +30652,8 @@ with pkgs;
 
   pacvim = callPackage ../games/pacvim { };
 
+  papermc-1_16_x = callPackage ../games/papermc/1.16.nix { };
+
   papermc-1_17_x = callPackage ../games/papermc/1.17.nix { };
 
   papermc-1_18_x = callPackage ../games/papermc/1.18.nix { };
