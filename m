From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/27] nixos/setup-etc: Add explicit return
Date: Fri, 08 Apr 2022 12:26:13 +0000
Message-ID: <167863.patch.682a1f9f538e@nixpkgs.nixlore.dev>
In-Reply-To: <167863@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863/commits/682a1f9f538e5837408fbab7ba93585270338c94
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/setup-etc.pl | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index 6b2cbedc9f7d..bbb14dc6013a 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -54,7 +54,6 @@ sub is_static {
         }
         return 1;
     }
-
     return 0;
 }
 
@@ -144,6 +143,8 @@ sub link {
     } elsif (-l "$_") {
         atomic_symlink "$static/$fn", $target or warn "could not create symlink $target";
     }
+
+    return;
 }
 
 find(\&link, $etc);
