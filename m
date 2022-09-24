From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] listmonk: fix runHook preInstall
Date: Sat, 24 Sep 2022 15:38:47 +0000
Message-ID: <192782.patch.9d727a74fa62@nixpkgs.nixlore.dev>
In-Reply-To: <192782@nixpkgs.nixlore.dev>
References: <192782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192782/commits/9d727a74fa6261295abcd4803ab4ea8f1bb09056
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/listmonk/frontend.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/mail/listmonk/frontend.nix b/pkgs/servers/mail/listmonk/frontend.nix
index fd2632f4ce6d..a8f52c59df51 100644
--- a/pkgs/servers/mail/listmonk/frontend.nix
+++ b/pkgs/servers/mail/listmonk/frontend.nix
@@ -22,7 +22,7 @@ yarn2nix-moretea.mkYarnPackage rec {
   NODE_OPTIONS = "--openssl-legacy-provider";
 
   installPhase = ''
-    run preInstall
+    runHook preInstall
 
     cd deps/listmonk-frontend/frontend
     npm run build
