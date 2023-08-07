From: "Christopher Crouse" <mail@amz-x.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] onlyoffice-documentservice: fix arch source lookup
Date: Mon, 07 Aug 2023 16:52:48 +0000
Message-ID: <247769.patch.7a570116181f@nixpkgs.nixlore.dev>
In-Reply-To: <247769@nixpkgs.nixlore.dev>
References: <247769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247769/commits/7a570116181fb2de1a26426aa93749b4281023b0
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../onlyoffice-documentserver/default.nix     | 32 +++++++++----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/servers/onlyoffice-documentserver/default.nix b/pkgs/servers/onlyoffice-documentserver/default.nix
index 0b6aaf32ca2d..67f868c5ca0e 100644
--- a/pkgs/servers/onlyoffice-documentserver/default.nix
+++ b/pkgs/servers/onlyoffice-documentserver/default.nix
@@ -12,27 +12,27 @@
 }:
 
 let
-  version = "7.4.1";
-  tag = lib.concatStringsSep "." (lib.take 3 (lib.splitVersion version));
-  dist = {
-    x86_64-linux = rec {
-      archSuffix = "amd64";
-      url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${tag}/onlyoffice-documentserver_${archSuffix}.deb";
-      hash = "sha256-60S8M1Y9BxuMxXGxEaxW82Va5lSnZZPfQnPq2ivTXdU=";
+  lookup = {
+    x86_64-linux = {
+      fileSuffix = "amd64.deb";
+      fileHash = "sha256-60S8M1Y9BxuMxXGxEaxW82Va5lSnZZPfQnPq2ivTXdU=";
     };
-    aarch64-linux = rec {
-      archSuffix = "arm64";
-      url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${tag}/onlyoffice-documentserver_${archSuffix}.deb";
-      hash = "sha256-z2Mp9q+KLpQLG3tVUZaD3jMYoRAXoq7s5wUhNnckTDg=";
+    aarch64-linux = {
+      fileSuffix = "arm64.deb";
+      fileHash = "sha256-z2Mp9q+KLpQLG3tVUZaD3jMYoRAXoq7s5wUhNnckTDg=";
     };
   };
   # var/www/onlyoffice/documentserver/server/DocService/docservice
-  onlyoffice-documentserver = stdenv.mkDerivation {
+  onlyoffice-documentserver = stdenv.mkDerivation rec {
     pname = "onlyoffice-documentserver";
-    inherit version;
-    src = fetchurl {
-      inherit (dist.${stdenv.hostPlatform.system} or
-      (throw "Unsupported system: ${stdenv.hostPlatform.system}")) url hash;
+    version = "7.4.1";
+    src = let
+      inherit (lookup.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}")) fileSuffix fileHash;
+      tag = lib.concatStringsSep "." (lib.take 3 (lib.splitVersion version));
+      url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${tag}/onlyoffice-documentserver_${fileSuffix}";
+      hash = "${fileHash}";
+    in fetchurl {
+      inherit url hash;
     };
 
     preferLocalBuild = true;
