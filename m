From: "Ian Macalinao" <ian@moving.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix formatting
Date: Mon, 29 Aug 2022 19:31:26 +0000
Message-ID: <188850.patch.85200fa38b22@nixpkgs.nixlore.dev>
In-Reply-To: <188850@nixpkgs.nixlore.dev>
References: <188850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188850/commits/85200fa38b22067582b56df48dcb3bd1a46e5596
X-GitHub-Login: macalinao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/aptos/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/blockchains/aptos/default.nix b/pkgs/applications/blockchains/aptos/default.nix
index 97d29f92e385..5fdb5c95e045 100644
--- a/pkgs/applications/blockchains/aptos/default.nix
+++ b/pkgs/applications/blockchains/aptos/default.nix
@@ -78,13 +78,11 @@ let
         rocksdb
         postgresql # libpq
         openssl # libssl
-      ] ++ (
-        lib.optional stdenv.isDarwin [
-          libiconv
-          DiskArbitration
-          Foundation
-        ]
-      );
+      ] ++ lib.optionals stdenv.isDarwin [
+        libiconv
+        DiskArbitration
+        Foundation
+      ];
 
       meta = with lib; {
         description = "A layer 1 for everyone";
