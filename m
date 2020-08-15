From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mycrypto: fix icon
Date: Sat, 15 Aug 2020 20:57:03 +0000
Message-ID: <95534.patch.eb888edf0a48@nixpkgs.nixlore.dev>
In-Reply-To: <95534@nixpkgs.nixlore.dev>
References: <95534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95534/commits/eb888edf0a48406c0c48f158664fd608bd054fc5
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/mycrypto/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/blockchains/mycrypto/default.nix b/pkgs/applications/blockchains/mycrypto/default.nix
index 717683f91bc7..094d65fc7f9e 100644
--- a/pkgs/applications/blockchains/mycrypto/default.nix
+++ b/pkgs/applications/blockchains/mycrypto/default.nix
@@ -41,6 +41,8 @@ in appimageTools.wrapType2 rec {
 
     mkdir -p $out/share
     cp -rt $out/share ${desktopItem}/share/applications ${appimageContents}/usr/share/icons
+    chmod -R +w $out/share
+    mv $out/share/icons/hicolor/{0x0,256x256}
   '';
 
   meta = with lib; {
