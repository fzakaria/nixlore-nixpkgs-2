From: "Lucas Ontivero" <lucasontivero@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wasabiwallet: 2.0.3 -> 2.0.4
Date: Mon, 28 Aug 2023 17:23:47 +0000
Message-ID: <252009.patch.582e30fb299b@nixpkgs.nixlore.dev>
In-Reply-To: <252009@nixpkgs.nixlore.dev>
References: <252009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252009/commits/582e30fb299b5fdf078db0a7029cb2e7261d0171
X-GitHub-Login: lontivero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/wasabiwallet/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/wasabiwallet/default.nix b/pkgs/applications/blockchains/wasabiwallet/default.nix
index 72865deb116a5..6cb29b28a72fa 100644
--- a/pkgs/applications/blockchains/wasabiwallet/default.nix
+++ b/pkgs/applications/blockchains/wasabiwallet/default.nix
@@ -31,11 +31,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "wasabiwallet";
-  version = "2.0.3";
+  version = "2.0.4";
 
   src = fetchurl {
     url = "https://github.com/zkSNACKs/WalletWasabi/releases/download/v${version}/Wasabi-${version}.tar.gz";
-    sha256 = "sha256-RlWaeOK6XqxyCIQQp1/X6iG9t7f3ER5K+S3ZvPg6wBg=";
+    sha256 = "sha256-VYyf9rKBRPpnxuaeO6aAq7cQwDfBRLRbH4SlPS+bxFQ=";
   };
 
   dontBuild = true;
@@ -62,6 +62,10 @@ stdenv.mkDerivation rec {
       --add-flags "$out/opt/${pname}/WalletWasabi.Fluent.Desktop.dll" \
       --suffix "LD_LIBRARY_PATH" : "${lib.makeLibraryPath runtimeLibs}"
 
+    makeWrapper "${dotnet-runtime}/bin/dotnet" "$out/bin/${pname}d" \
+      --add-flags "$out/opt/${pname}/WalletWasabi.Daemon.dll" \
+      --suffix "LD_LIBRARY_PATH" : "${lib.makeLibraryPath runtimeLibs}"
+
     cp -v $desktopItem/share/applications/* $out/share/applications
   '';
 
