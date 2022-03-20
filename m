From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sun, 20 Mar 2022 04:07:30 +0000
Message-ID: <164931.patch.8dce4f940e2b@nixpkgs.nixlore.dev>
In-Reply-To: <164931@nixpkgs.nixlore.dev>
References: <164931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164931/commits/8dce4f940e2b83a307d9f6acc47b15a1d0fd8c0a
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/atlassian/bamboo.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/atlassian/bamboo.nix b/pkgs/servers/atlassian/bamboo.nix
index 9b7cc48652b8..a60d41d41c1f 100644
--- a/pkgs/servers/atlassian/bamboo.nix
+++ b/pkgs/servers/atlassian/bamboo.nix
@@ -1,15 +1,14 @@
-{ stdenvNoCC, lib, fetchurl, mysql_jdbc ? null
+{ stdenvNoCC, lib, fetchurl, mysql_jdbc
 , withMysql ? true
 }:
 
-assert withMysql -> (mysql_jdbc != null);
 
 stdenvNoCC.mkDerivation rec {
   pname = "atlassian-bamboo";
   version = "8.1.3";
 
   src = fetchurl {
-    url = "https://product-downloads.atlassian.com/software/bamboo/downloads/${pname}-${version}.tar.gz";
+    url = "https://product-downloads.atlassian.com/software/bamboo/downloads/atlassian-bamboo-${version}.tar.gz";
     sha256 = "sha256-M406audmwCS4SRPj8oYxZ+tBpt9bGoOsA3+9WwdZ1fw=";
   };
 
