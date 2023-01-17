From: "ChaosAttractor" <lostattractor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qq: remove GTK_IM_MODULE_FILE prefix and add glib to buildInputs to fix input-method not works
Date: Tue, 17 Jan 2023 06:32:19 +0000
Message-ID: <211190.patch.2f994a85e102@nixpkgs.nixlore.dev>
In-Reply-To: <211190@nixpkgs.nixlore.dev>
References: <211190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211190/commits/2f994a85e102d29f603f06c7dc86fce0bb06fe21
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/qq/default.nix           | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/qq/default.nix b/pkgs/applications/networking/instant-messengers/qq/default.nix
index ac5c075e40aa..bc7b973c7b9b 100644
--- a/pkgs/applications/networking/instant-messengers/qq/default.nix
+++ b/pkgs/applications/networking/instant-messengers/qq/default.nix
@@ -17,7 +17,6 @@
 , at-spi2-core
 , autoPatchelfHook
 , wrapGAppsHook
-, makeWrapper
 }:
 
 let
@@ -43,7 +42,6 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     autoPatchelfHook
     wrapGAppsHook
-    makeWrapper
     dpkg
   ];
 
@@ -52,6 +50,7 @@ stdenv.mkDerivation {
     at-spi2-core
     cups
     gtk3
+    glib
     libdrm
     libgcrypt
     libkrb5
@@ -73,9 +72,7 @@ stdenv.mkDerivation {
     substituteInPlace $out/share/applications/qq.desktop \
       --replace "/opt/QQ/qq" "$out/bin/qq" \
       --replace "/usr/share" "$out/share"
-    makeWrapper $out/opt/QQ/qq $out/bin/qq \
-      --argv0 "qq" \
-      --prefix GTK_IM_MODULE_FILE : "/run/current-system/sw/etc/gtk-3.0/immodules.cache"
+    ln -s $out/opt/QQ/qq $out/bin/qq
 
     runHook postInstall
   '';
