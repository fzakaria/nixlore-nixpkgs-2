From: =?utf-8?q?Eduardo_S=C3=A1nchez_Mu=C3=B1oz?= <esm@eduardosm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gqrx: fix icon
Date: Wed, 09 Dec 2020 16:57:28 +0000
Message-ID: <106466.patch.57a8558f6357@nixpkgs.nixlore.dev>
In-Reply-To: <106466@nixpkgs.nixlore.dev>
References: <106466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106466/commits/57a8558f63571072b20f9e7110bcc490d7f92b49
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The icon is a single file, so it should be placed in `pixmaps` instead of `icons`.
---
 pkgs/applications/radio/gqrx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/radio/gqrx/default.nix b/pkgs/applications/radio/gqrx/default.nix
index b2402aad33eb..d4d90a6c63c8 100644
--- a/pkgs/applications/radio/gqrx/default.nix
+++ b/pkgs/applications/radio/gqrx/default.nix
@@ -27,7 +27,7 @@ mkDerivation rec {
 
   postInstall = ''
     install -vD $src/gqrx.desktop -t "$out/share/applications/"
-    install -vD $src/resources/icons/gqrx.svg -t "$out/share/icons/"
+    install -vD $src/resources/icons/gqrx.svg -t "$out/share/pixmaps/"
   '';
 
   meta = with stdenv.lib; {
