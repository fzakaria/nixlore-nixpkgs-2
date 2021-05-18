From: "Jichao Ouyang" <oyanglulu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] synology-drive-client: no hardcode url
Date: Tue, 18 May 2021 10:56:49 +0000
Message-ID: <123493.patch.6ad1b7a434ac@nixpkgs.nixlore.dev>
In-Reply-To: <123493@nixpkgs.nixlore.dev>
References: <123493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123493/commits/6ad1b7a434ac041a97fd29c10e9bbc58490ddc08
X-GitHub-Login: jcouyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/synology-drive-client/default.nix       | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/synology-drive-client/default.nix b/pkgs/applications/networking/synology-drive-client/default.nix
index cf45d5bf5f83..bdd9ddfa87d1 100644
--- a/pkgs/applications/networking/synology-drive-client/default.nix
+++ b/pkgs/applications/networking/synology-drive-client/default.nix
@@ -16,11 +16,13 @@
 , fetchurl
 , lib
 }:
-
-stdenv.mkDerivation {
+let
+  buildNumber = "11112";
+  versionNumber = "2.0.4";
+in stdenv.mkDerivation {
   pname = "synology-drive-client";
   
-  version = "2.0.4";
+  version = versionNumber;
 
   srcs = [
     (fetchurl {
@@ -28,7 +30,7 @@ stdenv.mkDerivation {
       sha256 = "01f9qgqkd6m3idr5f0w2k5cl9sjk7617fzp023d0qfnsw661wy56";
     })
     (fetchurl {
-      url = "https://global.download.synology.com/download/Utility/SynologyDriveClient/2.0.4-11112/Ubuntu/Installer/x86_64/synology-drive-client-11112.x86_64.deb";
+      url = "https://global.download.synology.com/download/Utility/SynologyDriveClient/${versionNumber}-${buildNumber}/Ubuntu/Installer/x86_64/synology-drive-client-${buildNumber}.x86_64.deb";
       sha256 = "0q9zyf98zw75j0yfwidqmc7jwf2zhg942xsqvkxxdqlrncmb4g01";
     })
   ];
