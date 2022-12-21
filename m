From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] php.packages.deployer: 6.8.0 -> 7.0.2
Date: Wed, 21 Dec 2022 11:23:45 +0000
Message-ID: <207092.patch.cb2c0447a03f@nixpkgs.nixlore.dev>
In-Reply-To: <207092@nixpkgs.nixlore.dev>
References: <207092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207092/commits/cb2c0447a03fa1dff69e649963606a1b83c43f44
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/deployer/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/deployer/default.nix b/pkgs/development/php-packages/deployer/default.nix
index bd15bb7db856..7aa1d342b18d 100644
--- a/pkgs/development/php-packages/deployer/default.nix
+++ b/pkgs/development/php-packages/deployer/default.nix
@@ -2,11 +2,11 @@
 
 mkDerivation rec {
   pname = "deployer";
-  version = "6.8.0";
+  version = "7.0.2";
 
   src = fetchurl {
-    url = "https://deployer.org/releases/v${version}/${pname}.phar";
-    sha256 = "09mxwfa7yszsiljbkxpsd4sghqngl08cn18v4g1fbsxp3ib3kxi5";
+    url = "https://github.com/deployphp/deployer/releases/download/v${version}/deployer.phar";
+    sha256 = "DdPTpKrEsnM4NZhD/J9Pl0sGJ2woVLQbb9VLB4ZHOTY=";
   };
 
   dontUnpack = true;
@@ -32,5 +32,6 @@ mkDerivation rec {
     homepage = "https://deployer.org/";
     mainProgram = "dep";
     maintainers = with maintainers; teams.php.members;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };
 }
