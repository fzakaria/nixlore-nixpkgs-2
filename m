From: "Leo Gaskin" <leo.gaskin@le0.gs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Use hardlinks for duplicate files in $out
Date: Thu, 09 Jul 2020 10:21:54 +0000
Message-ID: <92782.patch.a2c7bd3c7c6a@nixpkgs.nixlore.dev>
In-Reply-To: <92782@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782/commits/a2c7bd3c7c6afa4529c598486d285f81d0ed2f25
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/netdata/mosquitto.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/netdata/mosquitto.nix b/pkgs/tools/system/netdata/mosquitto.nix
index debb7e17ad5b..88a85f256f6c 100644
--- a/pkgs/tools/system/netdata/mosquitto.nix
+++ b/pkgs/tools/system/netdata/mosquitto.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   ];
 
   postInstall = ''
-    cp $out/lib/libmosquitto_static.a $out/lib/libmosquitto.a
-    cp $out/include/mosquitto.h $out/lib/mosquitto.h
+    ln $out/lib/libmosquitto_static.a $out/lib/libmosquitto.a
+    ln $out/include/mosquitto.h $out/lib/mosquitto.h
   '';
 }
