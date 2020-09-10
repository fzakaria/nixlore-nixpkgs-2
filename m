From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.age: fix build
Date: Thu, 10 Sep 2020 16:00:15 +0000
Message-ID: <97676.patch.3cdd40ed2755@nixpkgs.nixlore.dev>
In-Reply-To: <97676@nixpkgs.nixlore.dev>
References: <97676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97676/commits/3cdd40ed2755b84e56e0abb4052551367fec1ea5
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build broke by a recent bison update. Use bison_3_5.

(cherry picked from commit 58b66c0dcb7e4e720360fac85ed99ca30a3723ff)
---
 pkgs/servers/sql/postgresql/packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index 6dbb7a8ed11a..d45c2d37c8db 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -1,6 +1,8 @@
 self: super: {
 
-    age = super.callPackage ./ext/age.nix { };
+    age = super.callPackage ./ext/age.nix {
+      bison = self.bison_3_5;
+    };
 
     periods = super.callPackage ./ext/periods.nix { };
 
