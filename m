From: "Christopher Crouse" <mail@amz-x.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] onlyoffice-documentserver: added aarch64-linux support
Date: Mon, 07 Aug 2023 16:52:46 +0000
Message-ID: <247769.patch.f753639bd514@nixpkgs.nixlore.dev>
In-Reply-To: <247769@nixpkgs.nixlore.dev>
References: <247769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247769/commits/f753639bd5148bb2a6192b99709d51de76b159b9
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../onlyoffice-documentserver/default.nix     | 25 ++++++++++++++-----
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/onlyoffice-documentserver/default.nix b/pkgs/servers/onlyoffice-documentserver/default.nix
index cc2224ed95f8..b7de40ce6261 100644
--- a/pkgs/servers/onlyoffice-documentserver/default.nix
+++ b/pkgs/servers/onlyoffice-documentserver/default.nix
@@ -12,14 +12,27 @@
 }:
 
 let
+  version = "7.4.0";
+  tag = lib.concatStringsSep "." (lib.take 3 (lib.splitVersion version));
+  dist = {
+    x86_64-linux = rec {
+      archSuffix = "amd64";
+      url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${tag}/onlyoffice-documentserver_${archSuffix}.deb";
+      hash = "sha256-FL09EXxQlUZuJMMHYu9tSOH8ARPgzoqAKmQYV6225PU=";
+    };
+    aarch64-linux = rec {
+      archSuffix = "arm64";
+      url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${tag}/onlyoffice-documentserver_${archSuffix}.deb";
+      hash = "sha256-JHDdwLAfrH+hKF0c1UqcjwxTdeYFjWVEjzjG8HTcqaA=";
+    };
+  };
   # var/www/onlyoffice/documentserver/server/DocService/docservice
-  onlyoffice-documentserver = stdenv.mkDerivation rec {
+  onlyoffice-documentserver = stdenv.mkDerivation {
     pname = "onlyoffice-documentserver";
-    version = "7.4.0";
-
+    inherit version;
     src = fetchurl {
-      url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${lib.concatStringsSep "." (lib.take 3 (lib.splitVersion version))}/onlyoffice-documentserver_amd64.deb";
-      sha256 = "sha256-FL09EXxQlUZuJMMHYu9tSOH8ARPgzoqAKmQYV6225PU=";
+      inherit (dist.${stdenv.hostPlatform.system} or
+      (throw "Unsupported system: ${stdenv.hostPlatform.system}")) url hash;
     };
 
     preferLocalBuild = true;
@@ -143,7 +156,7 @@ let
       '';
       homepage = "ONLYOFFICE Document Server is an online office suite comprising viewers and editors";
       license = licenses.agpl3;
-      platforms = [ "x86_64-linux" ];
+      platforms = [ "x86_64-linux" "aarch64-linux" ];
       sourceProvenance = [ sourceTypes.binaryNativeCode ];
       maintainers = with maintainers; [ SuperSandro2000 ];
     };
