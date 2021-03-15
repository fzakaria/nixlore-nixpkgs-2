From: "ento" <ento+github@i.pearlwaffles.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql_10: build with icu67
Date: Mon, 15 Mar 2021 05:28:45 +0000
Message-ID: <116381.patch.41428a45eda5@nixpkgs.nixlore.dev>
In-Reply-To: <116381@nixpkgs.nixlore.dev>
References: <116381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116381/commits/41428a45eda5b0e289b8536667962a0b03b26ccb
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PostgreSQL 10.x is known to have issues compiling against icu 68.2:
https://www.postgresql.org/message-id/1159815.1608914156%40sss.pgh.pa.us
---
 pkgs/servers/sql/postgresql/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 3dd811b51fa7..d3cc2304c63b 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -216,6 +216,7 @@ in self: {
     this = self.postgresql_10;
     thisAttr = "postgresql_10";
     inherit self;
+    icu = self.icu67;
   };
 
   postgresql_11 = self.callPackage generic {
