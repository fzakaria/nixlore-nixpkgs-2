From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] listmonk: fix runHook postInstall
Date: Sat, 24 Sep 2022 15:38:48 +0000
Message-ID: <192782.patch.e15a604586f4@nixpkgs.nixlore.dev>
In-Reply-To: <192782@nixpkgs.nixlore.dev>
References: <192782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192782/commits/e15a604586f4c3bf0746278fa55225f445b94fff
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/listmonk/frontend.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/mail/listmonk/frontend.nix b/pkgs/servers/mail/listmonk/frontend.nix
index a8f52c59df51..81e5afa8fd96 100644
--- a/pkgs/servers/mail/listmonk/frontend.nix
+++ b/pkgs/servers/mail/listmonk/frontend.nix
@@ -29,7 +29,7 @@ yarn2nix-moretea.mkYarnPackage rec {
 
     mv dist $out
 
-    run postInstall
+    runHook postInstall
   '';
 
   doDist = false;
