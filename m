From: "thatboyjake" <45983348+thatboyjake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix roonbridge as a service and add callPackage to start
Date: Sun, 11 Dec 2022 20:47:56 +0000
Message-ID: <205677.patch.9ccb6a3ac678@nixpkgs.nixlore.dev>
In-Reply-To: <205677@nixpkgs.nixlore.dev>
References: <205677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205677/commits/9ccb6a3ac67867d94b0590bd4a7e22fcceaab800
X-GitHub-Login: facepunch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/roon-bridge/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/roon-bridge/default.nix b/pkgs/servers/roon-bridge/default.nix
index 865dbd63f7af..c0d282e98ef2 100644
--- a/pkgs/servers/roon-bridge/default.nix
+++ b/pkgs/servers/roon-bridge/default.nix
@@ -1,4 +1,5 @@
-{ alsa-lib
+{ callPackage
+, alsa-lib
 , alsa-utils
 , autoPatchelfHook
 , fetchurl
@@ -56,10 +57,6 @@ stdenv.mkDerivation {
       mkdir -p $out
       mv * $out
 
-      rm $out/check.sh
-      rm $out/start.sh
-      rm $out/VERSION
-
       ${fixBin "${placeholder "out"}/Bridge/RAATServer"}
       ${fixBin "${placeholder "out"}/Bridge/RoonBridge"}
       ${fixBin "${placeholder "out"}/Bridge/RoonBridgeHelper"}
