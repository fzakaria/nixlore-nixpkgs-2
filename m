From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] deconz: update meta
Date: Sun, 17 Sep 2023 18:21:48 +0000
Message-ID: <255726.patch.94ab517070c5@nixpkgs.nixlore.dev>
In-Reply-To: <255726@nixpkgs.nixlore.dev>
References: <255726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255726/commits/94ab517070c5090ace7eaaaa95bfce6ec9db07c1
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Set meta.mainProgram to silence lib.getExe warning.
* Fix meta.platforms - the .deb file we use as source only supports
  x86_64 linux.
* Set meta.sourceProvenance - the .deb file we use as source contains
  x86_64 linux binaries.
---
 pkgs/servers/deconz/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/deconz/default.nix b/pkgs/servers/deconz/default.nix
index ae1fb6119187..0b0d9840f016 100644
--- a/pkgs/servers/deconz/default.nix
+++ b/pkgs/servers/deconz/default.nix
@@ -77,7 +77,9 @@ stdenv.mkDerivation rec {
     description = "Manage Zigbee network with ConBee, ConBee II or RaspBee hardware";
     homepage = "https://www.dresden-elektronik.com/wireless/software/deconz.html";
     license = licenses.unfree;
-    platforms = with platforms; linux;
+    platforms = with platforms; [ "x86_64-linux" ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     maintainers = with maintainers; [ bjornfor ];
+    mainProgram = "deCONZ";
   };
 }
