From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] papermc-1_14_x: init at 1.14.4r245
Date: Mon, 20 Dec 2021 22:49:00 +0000
Message-ID: <151474.patch.2f0b1733126d@nixpkgs.nixlore.dev>
In-Reply-To: <151474@nixpkgs.nixlore.dev>
References: <151474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151474/commits/2f0b1733126d0e3085f52c35843be6ba8bb5f84b
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/papermc/1.14.nix     | 46 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/games/papermc/1.14.nix

diff --git a/pkgs/games/papermc/1.14.nix b/pkgs/games/papermc/1.14.nix
new file mode 100644
index 000000000000..938c627c5a29
--- /dev/null
+++ b/pkgs/games/papermc/1.14.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, fetchurl
+, bash
+, adoptopenjdk-jre-hotspot-bin-13
+}:
+
+let
+  mcVersion = "1.14.4";
+  buildNum = "245";
+  jar = fetchurl {
+    url = "https://papermc.io/api/v2/projects/paper/versions/${mcVersion}/builds/${buildNum}/downloads/paper-${mcVersion}-${buildNum}.jar";
+    sha256 = "vY7FzbIjcNN4FqbeJnmN89Kw1vnHyWyIykWhMD/qUOg=";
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
index 43a1e14817b0..884c6d289c52 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30652,6 +30652,8 @@ with pkgs;
 
   pacvim = callPackage ../games/pacvim { };
 
+  papermc-1_14_x = callPackage ../games/papermc/1.14.nix { };
+
   papermc-1_15_x = callPackage ../games/papermc/1.15.nix { };
 
   papermc-1_16_x = callPackage ../games/papermc/1.16.nix { };
