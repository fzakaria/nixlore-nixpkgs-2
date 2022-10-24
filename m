From: "Weathercold" <weathercold.scr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vscode: fix insiders build
Date: Mon, 24 Oct 2022 15:48:50 +0000
Message-ID: <197584.patch.ba882c53df26@nixpkgs.nixlore.dev>
In-Reply-To: <197584@nixpkgs.nixlore.dev>
References: <197584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197584/commits/ba882c53df26d1f767f46556797e5b62003083a5
X-GitHub-Login: Weathercold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently it was broken for a long time.
---
 .../editors/vscode/update-vscode.sh           | 48 ++++++++++---------
 pkgs/applications/editors/vscode/vscode.nix   | 27 +++++++----
 2 files changed, 43 insertions(+), 32 deletions(-)

diff --git a/pkgs/applications/editors/vscode/update-vscode.sh b/pkgs/applications/editors/vscode/update-vscode.sh
index 67ec7a21b346..1109297f73cb 100755
--- a/pkgs/applications/editors/vscode/update-vscode.sh
+++ b/pkgs/applications/editors/vscode/update-vscode.sh
@@ -14,27 +14,31 @@ if [ ! -f "$ROOT/vscode.nix" ]; then
   exit 1
 fi
 
-# VSCode
-
-VSCODE_VER=$(curl --fail --silent https://api.github.com/repos/Microsoft/vscode/releases/latest | jq --raw-output .tag_name)
-sed -i "s/version = \".*\"/version = \"${VSCODE_VER}\"/" "$ROOT/vscode.nix"
-
-VSCODE_X64_LINUX_URL="https://update.code.visualstudio.com/${VSCODE_VER}/linux-x64/stable"
-VSCODE_X64_LINUX_SHA256=$(nix-prefetch-url ${VSCODE_X64_LINUX_URL})
-sed -i "s/x86_64-linux = \".\{52\}\"/x86_64-linux = \"${VSCODE_X64_LINUX_SHA256}\"/" "$ROOT/vscode.nix"
+update_vscode () {
+  VSCODE_VER=$1
+  IS_INSIDERS=$2
+  ARCH=$3
+  ARCH_LONG=$4
+  CHANNEL=$($IS_INSIDERS && echo "insider" || echo "stable")
+  VSCODE_URL="https://update.code.visualstudio.com/${VSCODE_VER}/${ARCH}/${CHANNEL}"
+  VSCODE_SHA256=$(nix-prefetch-url ${VSCODE_URL})
+  sed -i "s/${CHANNEL}-${ARCH_LONG} = \".\{52\}\"/${CHANNEL}-${ARCH_LONG} = \"${VSCODE_SHA256}\"/" "$ROOT/vscode.nix"
+}
 
-VSCODE_X64_DARWIN_URL="https://update.code.visualstudio.com/${VSCODE_VER}/darwin/stable"
-VSCODE_X64_DARWIN_SHA256=$(nix-prefetch-url ${VSCODE_X64_DARWIN_URL})
-sed -i "s/x86_64-darwin = \".\{52\}\"/x86_64-darwin = \"${VSCODE_X64_DARWIN_SHA256}\"/" "$ROOT/vscode.nix"
-
-VSCODE_AARCH64_LINUX_URL="https://update.code.visualstudio.com/${VSCODE_VER}/linux-arm64/stable"
-VSCODE_AARCH64_LINUX_SHA256=$(nix-prefetch-url ${VSCODE_AARCH64_LINUX_URL})
-sed -i "s/aarch64-linux = \".\{52\}\"/aarch64-linux = \"${VSCODE_AARCH64_LINUX_SHA256}\"/" "$ROOT/vscode.nix"
-
-VSCODE_AARCH64_DARWIN_URL="https://update.code.visualstudio.com/${VSCODE_VER}/darwin-arm64/stable"
-VSCODE_AARCH64_DARWIN_SHA256=$(nix-prefetch-url ${VSCODE_AARCH64_DARWIN_URL})
-sed -i "s/aarch64-darwin = \".\{52\}\"/aarch64-darwin = \"${VSCODE_AARCH64_DARWIN_SHA256}\"/" "$ROOT/vscode.nix"
+# VSCode
 
-VSCODE_ARMV7L_LINUX_URL="https://update.code.visualstudio.com/${VSCODE_VER}/linux-armhf/stable"
-VSCODE_ARMV7L_LINUX_SHA256=$(nix-prefetch-url ${VSCODE_ARMV7L_LINUX_URL})
-sed -i "s/armv7l-linux = \".\{52\}\"/armv7l-linux = \"${VSCODE_ARMV7L_LINUX_SHA256}\"/" "$ROOT/vscode.nix"
+VSCODE_STABLE_VER=$(curl --fail --silent https://update.code.visualstudio.com/api/releases/stable | jq --raw-output .[0])
+VSCODE_INSIDERS_VER=$(curl --fail --silent https://update.code.visualstudio.com/api/releases/insider | jq --raw-output .[0])
+sed -i "s/version = if isInsiders then \".*\" else \".*\"/version = if isInsiders then \"${VSCODE_INSIDERS_VER}\" else \"${VSCODE_STABLE_VER}\"/" "$ROOT/vscode.nix"
+
+update_vscode $VSCODE_STABLE_VER false linux-x64 x86_64-linux
+update_vscode $VSCODE_STABLE_VER false darwin x86_64-darwin
+update_vscode $VSCODE_STABLE_VER false linux-arm64 aarch64-linux
+update_vscode $VSCODE_STABLE_VER false darwin-arm64 aarch64-darwin
+update_vscode $VSCODE_STABLE_VER false linux-armhf armv7l-linux
+
+update_vscode $VSCODE_INSIDERS_VER true linux-x64 x86_64-linux
+update_vscode $VSCODE_INSIDERS_VER true darwin x86_64-darwin
+update_vscode $VSCODE_INSIDERS_VER true linux-arm64 aarch64-linux
+update_vscode $VSCODE_INSIDERS_VER true darwin-arm64 aarch64-darwin
+update_vscode $VSCODE_INSIDERS_VER true linux-armhf armv7l-linux
diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 7788105e1d4f..4b1b3b7c2106 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -6,6 +6,7 @@
 let
   inherit (stdenv.hostPlatform) system;
   throwSystem = throw "Unsupported system: ${system}";
+  channel = if isInsiders then "insider" else "stable";
 
   plat = {
     x86_64-linux = "linux-x64";
@@ -18,17 +19,23 @@ let
   archive_fmt = if stdenv.isDarwin then "zip" else "tar.gz";
 
   sha256 = {
-    x86_64-linux = "0cf6zlwslii30877p5vb0varxs6ai5r1g9wxx1b45yrmp7rvda91";
-    x86_64-darwin = "0j9kb7j2rvrgc2dzxhi1nzs78lzhpkfk3gcqcq84hcsga0n59y03";
-    aarch64-linux = "1bf2kvnd2pz2sk26bq1wm868bvvmrg338ipysmryilhk0l490vcx";
-    aarch64-darwin = "1rwwrzabxgw2wryi6rp8sc1jqps54p7a3cjpn4q94kds8rk5j0qn";
-    armv7l-linux = "0p2kwfq74lz43vpfh90xfrqsz7nwgcjsvqwkifkchp1m3xnil742";
-  }.${system} or throwSystem;
+    stable-x86_64-linux = "0cf6zlwslii30877p5vb0varxs6ai5r1g9wxx1b45yrmp7rvda91";
+    stable-x86_64-darwin = "0j9kb7j2rvrgc2dzxhi1nzs78lzhpkfk3gcqcq84hcsga0n59y03";
+    stable-aarch64-linux = "1bf2kvnd2pz2sk26bq1wm868bvvmrg338ipysmryilhk0l490vcx";
+    stable-aarch64-darwin = "1rwwrzabxgw2wryi6rp8sc1jqps54p7a3cjpn4q94kds8rk5j0qn";
+    stable-armv7l-linux = "0p2kwfq74lz43vpfh90xfrqsz7nwgcjsvqwkifkchp1m3xnil742";
+
+    insider-x86_64-linux = "08yw98bcj7d1v2shapgddsc2ma8jxl7xnyq8nvgqb4cqw8nmd4p6";
+    insider-x86_64-darwin = "08wizyz65abg8frl2v0vzxl4wy0m0zb90rhz636n3kwbzzxyd5d4";
+    insider-aarch64-linux = "0v14yshs816qspffs1gh7mk0jv6m5jmabjfnwmdsljqnf23hj221";
+    insider-aarch64-darwin = "1jcblhr7565d2kzsazskdlrzylxfcmci8npd5g38v1znmpgrmby9";
+    insider-armv7l-linux = "00w6kmafpssm70l58ivp0gcdql8g7w4dbzah7iw3cr1qnhjpxc5i";
+  }."${channel}-${system}" or throwSystem;
 in
   callPackage ./generic.nix rec {
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
-    version = "1.72.2";
+    version = if isInsiders then "1.73.0-insider" else "1.72.2";
     pname = "vscode";
 
     executableName = "code" + lib.optionalString isInsiders "-insiders";
@@ -38,7 +45,7 @@ in
 
     src = fetchurl {
       name = "VSCode_${version}_${plat}.${archive_fmt}";
-      url = "https://update.code.visualstudio.com/${version}/${plat}/stable";
+      url = "https://update.code.visualstudio.com/${version}/${plat}/${channel}";
       inherit sha256;
     };
 
@@ -51,7 +58,7 @@ in
         Open source source code editor developed by Microsoft for Windows,
         Linux and macOS
       '';
-      mainProgram = "code";
+      mainProgram = if isInsiders then "code-insiders" else "code";
       longDescription = ''
         Open source source code editor developed by Microsoft for Windows,
         Linux and macOS. It includes support for debugging, embedded Git
@@ -62,7 +69,7 @@ in
       homepage = "https://code.visualstudio.com/";
       downloadPage = "https://code.visualstudio.com/Updates";
       license = licenses.unfree;
-      maintainers = with maintainers; [ eadwu synthetica maxeaubrey bobby285271 ];
+      maintainers = with maintainers; [ eadwu synthetica maxeaubrey bobby285271 weathercold ];
       platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" "aarch64-linux" "armv7l-linux" ];
     };
   }
