From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kitops: pass every checkFlags element to go test
Date: Sun, 13 Dec 2026 05:15:13 +0000
Message-ID: <601693.patch.7df8b4f7bed9@nixpkgs.nixlore.dev>
In-Reply-To: <601693@nixpkgs.nixlore.dev>
References: <601693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601693/commits/7df8b4f7bed9fe2c63e73ff716ade844bdc473c4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213051513.8e6g2auH1pABBPWKoe7L1K7eFIsWfxWI36OXwwsqoWs@z>

---
 pkgs/by-name/ki/kitops/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ki/kitops/package.nix b/pkgs/by-name/ki/kitops/package.nix
index 79461b6f11d8..23999fef2e7c 100644
--- a/pkgs/by-name/ki/kitops/package.nix
+++ b/pkgs/by-name/ki/kitops/package.nix
@@ -49,7 +49,7 @@ buildGoModule (finalAttrs: {
   checkPhase = ''
     runHook preCheck
     export GOFLAGS=''${GOFLAGS//-trimpath/}
-    go test ./... "$checkFlags"
+    go test ./... "''${checkFlags[@]}"
     runHook postCheck
   '';
 
