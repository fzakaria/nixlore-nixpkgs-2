From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arcanist: use php80
Date: Wed, 15 Jun 2022 22:46:07 +0000
Message-ID: <177810.patch.cdbaea72b0c1@nixpkgs.nixlore.dev>
In-Reply-To: <177810@nixpkgs.nixlore.dev>
References: <177810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177810/commits/cdbaea72b0c1f0a0485b7f5a477feea44a6a55f3
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PHP8 is still an ongoing effort.
See https://secure.phabricator.com/T13588

PHP 8.1 will crash the build where 8.0 would just emit warnings
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1271dded51a3..3cfa0875a4b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1796,7 +1796,9 @@ with pkgs;
   }) arangodb_3_3 arangodb_3_4 arangodb_3_5;
   arangodb = arangodb_3_4;
 
-  arcanist = callPackage ../development/tools/misc/arcanist { php = php81; };
+  arcanist = callPackage ../development/tools/misc/arcanist {
+    php = php80;
+  };
 
   arduino = arduino-core.override { withGui = true; };
 
