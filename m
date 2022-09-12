From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] usql: add platforms
Date: Mon, 12 Sep 2022 21:02:07 +0000
Message-ID: <190977.patch.cbb334055707@nixpkgs.nixlore.dev>
In-Reply-To: <190977@nixpkgs.nixlore.dev>
References: <190977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190977/commits/cbb334055707102ed5f762d732420eb6c57cbfc7
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/usql/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/usql/default.nix b/pkgs/applications/misc/usql/default.nix
index 166a4e1d3019..cc02a5d1c899 100644
--- a/pkgs/applications/misc/usql/default.nix
+++ b/pkgs/applications/misc/usql/default.nix
@@ -57,7 +57,6 @@ buildGoModule rec {
     homepage = "https://github.com/xo/usql";
     license = licenses.mit;
     maintainers = with maintainers; [ georgyo anthonyroussel ];
-    # usql does not build on ARM.
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    platforms = with platforms; linux ++ darwin;
   };
 }
