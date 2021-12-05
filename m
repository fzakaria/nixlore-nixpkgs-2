From: "Simon Weber" <sweber2342@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] zigbee2mqtt: transpile typescript in post install hook
Date: Sun, 05 Dec 2021 18:02:00 +0000
Message-ID: <148752.patch.6d1ca973c733@nixpkgs.nixlore.dev>
In-Reply-To: <148752@nixpkgs.nixlore.dev>
References: <148752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148752/commits/6d1ca973c733c09d9e317136a0e24ebe7172e6bb
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/zigbee2mqtt/default.nix | 4 ++++
 pkgs/servers/zigbee2mqtt/update.sh   | 1 +
 2 files changed, 5 insertions(+)

diff --git a/pkgs/servers/zigbee2mqtt/default.nix b/pkgs/servers/zigbee2mqtt/default.nix
index 3de413f95019..1a3a31e75cd4 100644
--- a/pkgs/servers/zigbee2mqtt/default.nix
+++ b/pkgs/servers/zigbee2mqtt/default.nix
@@ -17,6 +17,10 @@ package.override rec {
 
   passthru.tests.zigbee2mqtt = nixosTests.zigbee2mqtt;
 
+  postInstall = ''
+    npm run build
+  '';
+
   meta = with pkgs.lib; {
     description = "Zigbee to MQTT bridge using zigbee-shepherd";
     license = licenses.gpl3;
diff --git a/pkgs/servers/zigbee2mqtt/update.sh b/pkgs/servers/zigbee2mqtt/update.sh
index f1caee633885..df4ca6266631 100755
--- a/pkgs/servers/zigbee2mqtt/update.sh
+++ b/pkgs/servers/zigbee2mqtt/update.sh
@@ -18,6 +18,7 @@ curl -LO $ZIGBEE2MQTT/npm-shrinkwrap.json
 node2nix \
   --composition node.nix \
   --lock npm-shrinkwrap.json \
+  --development \
   --no-copy-node-env \
   --node-env ../../development/node-packages/node-env.nix \
   --nodejs-14 \
