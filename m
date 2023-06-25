From: "William Veal Phan" <william.veal-phan@ledger.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cod: mark package as not broken on linux
Date: Sun, 25 Jun 2023 23:15:48 +0000
Message-ID: <239841.patch.9a6b99ec5acb@nixpkgs.nixlore.dev>
In-Reply-To: <239841@nixpkgs.nixlore.dev>
References: <239841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239841/commits/9a6b99ec5acb7e6cb572f54dd2a92dade66680e8
X-GitHub-Login: wahtique
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cod/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/cod/default.nix b/pkgs/tools/misc/cod/default.nix
index 0a6a3178ece7..e80abc03a794 100644
--- a/pkgs/tools/misc/cod/default.nix
+++ b/pkgs/tools/misc/cod/default.nix
@@ -33,6 +33,6 @@ buildGoModule rec {
     homepage = "https://github.com/dim-an/cod/";
     license = licenses.asl20;
     maintainers = with maintainers; [ SuperSandro2000 ];
-    broken = true;
+    broken = stdenv.isDarwin;
   };
 }
