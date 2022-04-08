From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/27] nixos/setup-etc: Refactor postfix if
Date: Fri, 08 Apr 2022 12:26:16 +0000
Message-ID: <167863.patch.108b8ee6341c@nixpkgs.nixlore.dev>
In-Reply-To: <167863@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863/commits/108b8ee6341cce48abe944615f30a9b48af2f619
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/setup-etc.pl | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index 352832bff0d0..cc3dd5db2ab0 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -47,7 +47,9 @@ sub is_static {
         closedir(DIR);
 
         foreach my $name (@names) {
-            next if $name eq "." || $name eq "..";
+            if ($name eq "." || $name eq "..") {
+                next;
+            }
             if (not (is_static("$path/$name"))) {
                 return 0;
             }
