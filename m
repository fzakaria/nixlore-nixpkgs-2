From: "Max Hausch" <github@hausch.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/27] nixos/setup-etc: Don't return 0 in is_static
Date: Fri, 08 Apr 2022 12:26:30 +0000
Message-ID: <167863.patch.962dc5c8c147@nixpkgs.nixlore.dev>
In-Reply-To: <167863@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863/commits/962dc5c8c147244341dd4dd11230088c8feddf03
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/setup-etc.pl | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index d84c2f80ba9f..6a9e8b23c201 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -47,12 +47,12 @@ sub is_static ($path) {
         my @names = read_dir($path);
         foreach my $name (@names) {
             if (not (is_static("$path/$name"))) {
-                return 0;
+                return;
             }
         }
         return 1;
     }
-    return 0;
+    return;
 }
 
 # Remove dangling symlinks that point to /etc/static.  These are
