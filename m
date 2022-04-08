From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/27] nixos/setup-etc: Also skip /etc/static when checking for references to $static
Date: Fri, 08 Apr 2022 12:26:18 +0000
Message-ID: <167863.patch.0a539b85bbc9@nixpkgs.nixlore.dev>
In-Reply-To: <167863@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863/commits/0a539b85bbc9078d5d384b06b85fef417a55cd74
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/setup-etc.pl | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index c782e70cc739..05efa20e7f64 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -67,17 +67,18 @@ sub is_static {
 # in the current one.  For efficiency, don't look under /etc/nixos
 # (where all the NixOS sources live).
 sub cleanup {
-    if ($File::Find::name eq "/etc/nixos") {
+    my $filename = $_;
+    if ($File::Find::name eq "/etc/nixos" || $File::Find::name eq "/etc/static") {
         $File::Find::prune = 1;
         return;
     }
-    if (-l $_) {
-        my $target = readlink($_);
+    if (-l $filename) {
+        my $target = readlink($filename);
         if (substr($target, 0, length($static)) eq $static) {
             my $x = $static . substr($File::Find::name, length("/etc/"));
             if (not (-l $x)) {
                 print(STDERR "removing obsolete symlink ‘$File::Find::name’...\n");
-                unlink("$_");
+                unlink("$filename");
             }
         }
     }
