From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] dtv-scan-tables: update/extend meta descriptions
Date: Sun, 15 Jan 2023 12:52:46 +0000
Message-ID: <210907.patch.b8714f08a47a@nixpkgs.nixlore.dev>
In-Reply-To: <210907@nixpkgs.nixlore.dev>
References: <210907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210907/commits/b8714f08a47abf6163955a5e218d896161bfe774
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `description`: add some keywords that help
  users in need of transponder tables to find this package.
* `longDescription`: add
---
 pkgs/data/misc/dtv-scan-tables/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/misc/dtv-scan-tables/default.nix b/pkgs/data/misc/dtv-scan-tables/default.nix
index 4cbf43c144b2..0c53436f8e5f 100644
--- a/pkgs/data/misc/dtv-scan-tables/default.nix
+++ b/pkgs/data/misc/dtv-scan-tables/default.nix
@@ -26,9 +26,20 @@ stdenv.mkDerivation rec {
   allowedReferences = [ ];
 
   meta = with lib; {
-    description = "Digital TV scan tables";
+    description = "Digital TV (DVB) channel/transponder scan tables";
     homepage = "https://github.com/tvheadend/dtv-scan-tables";
     license = with licenses; [ gpl2Only lgpl21Only ];
+    longDescription = ''
+      When scanning for dvb channels,
+      most applications require an initial set of
+      transponder coordinates (frequencies etc.).
+      These coordinates differ, depending of the
+      receiver's location or on the satellite.
+      The package delivers a collection of transponder
+      tables ready to be used by software like "dvbv5-scan".
+      The package at hand is maintained and used by tvheadend,
+      it is a fork of the original one hosted by linuxtv.org.
+    '';
     maintainers = with maintainers; [ ];
   };
 }
