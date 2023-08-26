From: "laura" <118690640+LAURAilway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] harsh: init at 0.8.28
Date: Sat, 26 Aug 2023 06:09:11 +0000
Message-ID: <251521.patch.17dc84f1e485@nixpkgs.nixlore.dev>
In-Reply-To: <251521@nixpkgs.nixlore.dev>
References: <251521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251521/commits/17dc84f1e485bc63b44f3c7c6fbaded95c219744
X-GitHub-Login: LAURAilway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/harsh/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/harsh/default.nix b/pkgs/applications/misc/harsh/default.nix
index 67bea9145b787..2f20fa9be8e88 100644
--- a/pkgs/applications/misc/harsh/default.nix
+++ b/pkgs/applications/misc/harsh/default.nix
@@ -9,12 +9,11 @@ stdenv.mkDerivation rec {
     sha256 = "0ydz8srxyca1g2wrbvskx69s874rksn2nh4rj54s4xvd5pblyiqq";
   };
 
-  dontUnpack = true;
-  dontConfigure = true;
-  dontBuild = true;
+  unpackPhase = ''
+    tar -xf ${src}
+  '';
 
   installPhase = ''
-    tar -xf ${src} -C ./
     mkdir -p $out/bin/
     cp harsh $out/bin/
   '';
