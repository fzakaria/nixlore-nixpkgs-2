From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gearboy: pass every makeFlags element to make bundle
Date: Sun, 13 Dec 2026 05:06:07 +0000
Message-ID: <601688.patch.4ab1cce97b93@nixpkgs.nixlore.dev>
In-Reply-To: <601688@nixpkgs.nixlore.dev>
References: <601688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601688/commits/4ab1cce97b93b330999a551d8063b663ca3f7101
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gearboy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/gearboy/package.nix b/pkgs/by-name/ge/gearboy/package.nix
index f4d6db8f6529..0ac8fb4840eb 100644
--- a/pkgs/by-name/ge/gearboy/package.nix
+++ b/pkgs/by-name/ge/gearboy/package.nix
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString isDarwin ''
     # create the Gearboy.app bundle
-    make $makeFlags bundle
+    make "''${makeFlags[@]}" bundle
 
     mkdir -p $out/{bin,Applications}
     cp -r platforms/macos/Gearboy.app $out/Applications/Gearboy.app
