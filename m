From: "Kritnich" <kritnich@kritni.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pz-server: init at b41
Date: Sat, 01 Jan 2022 02:53:49 +0000
Message-ID: <153023.patch.24b09d539c75@nixpkgs.nixlore.dev>
In-Reply-To: <153023@nixpkgs.nixlore.dev>
References: <153023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153023/commits/24b09d539c75c0a631688e8839ba6221918d7849
X-GitHub-Login: Kritnich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pz-server/default.nix | 85 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 +
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/games/pz-server/default.nix

diff --git a/pkgs/games/pz-server/default.nix b/pkgs/games/pz-server/default.nix
new file mode 100644
index 000000000000..7d501b938b77
--- /dev/null
+++ b/pkgs/games/pz-server/default.nix
@@ -0,0 +1,85 @@
+{ stdenv
+, lib
+, callPackage
+, jre
+, makeWrapper
+, fetchSteamDepot
+, symlinkJoin }:
+
+let
+  version = "b41";
+
+  steamworks-sdk = fetchSteamDepot {
+    name = "steamworks-sdk";
+    appId = 380870;
+    depotId = 1006;
+    manifestId = 1145429015527304256;
+    sha256 = "1y4lwxq2flqb7njha0ff0fag9iqd8asd1lgmq5b968bbw6adfx81";
+  };
+
+  pz-media = fetchSteamDepot {
+    name = "pz-media";
+    appId = 380870;
+    depotId = 380871;
+    manifestId = 597018528582984283;
+    sha256 = "1p4606cg5bjh4jxid2ii0fpbij88xsl8yrhgsjzs9gmwa0jivjaz";
+  };
+
+  pz-linux = fetchSteamDepot {
+    name = "pz-linux";
+    appId = 380870;
+    depotId = 380873;
+    manifestId = 7058797271499103796;
+    sha256 = "12d2c7vk9z5nj8lpdjx35amw5c23dgiz4drmjg9gy33jp9g67r0v";
+  };
+
+in stdenv.mkDerivation rec {
+  pname = "pz-server";
+  inherit version;
+
+  src = symlinkJoin {
+    name = "pz-server";
+    paths = [ pz-media pz-linux steamworks-sdk ];
+  };
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    jre
+  ];
+
+  installPhase = let
+    shareDir = "$out/share/pz-server";
+  in ''
+    mkdir -p ${shareDir}
+    cp -Lr $src/* ${shareDir}
+
+    makeWrapper ${jre}/bin/java $out/bin/pz-server \
+    --run "cd ${shareDir}" \
+    --prefix LD_PRELOAD : libjsig.so \
+    --prefix LD_LIBRARY_PATH : ${shareDir}/linux64 \
+    --add-flags "-Dzomboid.steam=1 -Dzomboid.znetlog=1" \
+    --add-flags "-Djava.awt.headless=true" \
+    --add-flags "-Djava.library.path=${shareDir}/.:${shareDir}/natives:${shareDir}/linux64" \
+    --add-flags "-Djava.security.egd=file:/dev/urandom" \
+    --add-flags "-XX:+UseZGC" \
+    --add-flags "-XX:-OmitStackTraceInFastThrow" \
+    --add-flags "-cp ${shareDir}/java/.:${shareDir}/java/*" \
+    --add-flags "zombie.network.GameServer"
+  '';
+
+  meta = with lib; {
+    description = "The Ultimate Zombie Survival RPG";
+    homepage    = "https://projectzomboid.com/";
+    license     = licenses.unfree;
+    platforms   = platforms.unix;
+    maintainers = with maintainers; [ kritnich ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c49daf22739b..3fb2d87f9d1a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30990,6 +30990,8 @@ with pkgs;
 
   pysolfc = python3Packages.callPackage ../games/pysolfc { };
 
+  pz-server = callPackage ../games/pz-server { };
+
   qqwing = callPackage ../games/qqwing { };
 
   quake3wrapper = callPackage ../games/quake3/wrapper { };
