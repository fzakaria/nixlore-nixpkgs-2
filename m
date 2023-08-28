From: "Lucas Ontivero" <lucasontivero@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove dotnet dependency
Date: Mon, 28 Aug 2023 17:23:48 +0000
Message-ID: <252009.patch.cb498323ae2b@nixpkgs.nixlore.dev>
In-Reply-To: <252009@nixpkgs.nixlore.dev>
References: <252009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252009/commits/cb498323ae2bf73e8047889691afcb3fec4028b7
X-GitHub-Login: lontivero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/wasabiwallet/default.nix             | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/blockchains/wasabiwallet/default.nix b/pkgs/applications/blockchains/wasabiwallet/default.nix
index 6cb29b28a72fa..d6315d233b9e0 100644
--- a/pkgs/applications/blockchains/wasabiwallet/default.nix
+++ b/pkgs/applications/blockchains/wasabiwallet/default.nix
@@ -3,24 +3,18 @@
 , makeWrapper
 , fetchurl
 , makeDesktopItem
-, curl
-, dotnetCorePackages
 , lttng-ust_2_12
 , fontconfig
-, krb5
 , openssl
 , xorg
 , zlib
 }:
 
 let
-  dotnet-runtime = dotnetCorePackages.runtime_6_0;
   # These libraries are dynamically loaded by the application,
   # and need to be present in LD_LIBRARY_PATH
   runtimeLibs = [
-    curl
     fontconfig.lib
-    krb5
     openssl
     stdenv.cc.cc.lib
     xorg.libX11
@@ -58,12 +52,10 @@ stdenv.mkDerivation rec {
     mkdir -p $out/opt/${pname} $out/bin $out/share/applications
     cp -Rv . $out/opt/${pname}
 
-    makeWrapper "${dotnet-runtime}/bin/dotnet" "$out/bin/${pname}" \
-      --add-flags "$out/opt/${pname}/WalletWasabi.Fluent.Desktop.dll" \
+    makeWrapper "$out/opt/${pname}/wassabee" "$out/bin/${pname}" \
       --suffix "LD_LIBRARY_PATH" : "${lib.makeLibraryPath runtimeLibs}"
 
-    makeWrapper "${dotnet-runtime}/bin/dotnet" "$out/bin/${pname}d" \
-      --add-flags "$out/opt/${pname}/WalletWasabi.Daemon.dll" \
+    makeWrapper "$out/opt/${pname}/wassabeed" "$out/bin/${pname}d" \
       --suffix "LD_LIBRARY_PATH" : "${lib.makeLibraryPath runtimeLibs}"
 
     cp -v $desktopItem/share/applications/* $out/share/applications
