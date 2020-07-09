From: "Leo Gaskin" <leo.gaskin@le0.gs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Replace explicit buildPhase with makeFlags
Date: Thu, 09 Jul 2020 10:21:53 +0000
Message-ID: <92782.patch.cb06d3c8dec8@nixpkgs.nixlore.dev>
In-Reply-To: <92782@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782/commits/cb06d3c8dec813c00023c86cec01c60da1bd59a4
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/netdata/mosquitto.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/system/netdata/mosquitto.nix b/pkgs/tools/system/netdata/mosquitto.nix
index 9c5225048a99..debb7e17ad5b 100644
--- a/pkgs/tools/system/netdata/mosquitto.nix
+++ b/pkgs/tools/system/netdata/mosquitto.nix
@@ -27,10 +27,9 @@ stdenv.mkDerivation rec {
     "-DWITH_DOCS=NO"
   ];
 
-  buildPhase = ''
-    cd lib
-    make install
-  '';
+  makeFlags = [
+    "-Clib"
+  ];
 
   postInstall = ''
     cp $out/lib/libmosquitto_static.a $out/lib/libmosquitto.a
