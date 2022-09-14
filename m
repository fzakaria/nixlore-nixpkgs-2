From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mynewt-newtmgr: enable checks
Date: Wed, 14 Sep 2022 21:20:32 +0000
Message-ID: <191233.patch.584e438e66a5@nixpkgs.nixlore.dev>
In-Reply-To: <191233@nixpkgs.nixlore.dev>
References: <191233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191233/commits/584e438e66a56bc38dfda20419cd24af18b3eb66
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mynewt-newtmgr/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/mynewt-newtmgr/default.nix b/pkgs/tools/misc/mynewt-newtmgr/default.nix
index 671ac9c1b9b9..aa0090373b10 100644
--- a/pkgs/tools/misc/mynewt-newtmgr/default.nix
+++ b/pkgs/tools/misc/mynewt-newtmgr/default.nix
@@ -17,16 +17,15 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-+vOZoueoMqlGnopLKc6pCgTmcgI34pxaMNbr6Y+JCfQ=";
 
-  doCheck = false;
-
   meta = with lib; {
     homepage = "https://mynewt.apache.org/";
     description = "Tool to communicate with devices running Mynewt OS";
     longDescription = ''
-    Newt Manager (newtmgr) is the application tool that enables a user to
-    communicate with and manage remote devices running the Mynewt OS
+      Newt Manager (newtmgr) is the application tool that enables a user to
+      communicate with and manage remote devices running the Mynewt OS
     '';
     license = licenses.asl20;
     maintainers = with maintainers; [ bezmuth ];
+    platforms = platforms.unix;
   };
 }
