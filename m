From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] id3tool: minor style fixes
Date: Sat, 29 Jan 2022 15:09:27 +0000
Message-ID: <157290.patch.ab81ed6e634b@nixpkgs.nixlore.dev>
In-Reply-To: <157290@nixpkgs.nixlore.dev>
References: <157290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157290/commits/ab81ed6e634bd5251075e729397a226502e65204
X-GitHub-Login: danielb2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/id3tool/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/id3tool/default.nix b/pkgs/applications/audio/id3tool/default.nix
index 9c7b385fa19e..ddedfb567be0 100644
--- a/pkgs/applications/audio/id3tool/default.nix
+++ b/pkgs/applications/audio/id3tool/default.nix
@@ -1,21 +1,27 @@
-{ stdenv, lib, fetchurl }:
+{ lib, stdenv, fetchurl }:
 
 stdenv.mkDerivation {
-  name = "id3tool-1.2a";
+  pname = "id3tool";
+  version = "1.2a";
+
   src = fetchurl {
     url = "http://nekohako.xware.cx/id3tool/id3tool-1.2a.tar.gz";
     sha256 = "eQjWbFqr4qU66AGegjT0IxSF2Avksv5yydBAE8/xyuw=";
   };
 
   installPhase = ''
-    mkdir -p $out/bin
-    mv id3tool $out/bin
+    runHook preInstall
+
+    install -D id3tool "$out/bin/id3tool"
+
+    runHook postInstall
   '';
 
   meta = with lib; {
     description = "ID3 editing tool";
     homepage = "http://nekohako.xware.cx/id3tool/";
     license = licenses.bsd3;
+    maintainers = with maintainers; [  ];
     platforms = with platforms; linux ++ darwin;
   };
 }
