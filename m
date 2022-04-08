From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/27] nixos/setup-etc: Rename $dir -> $dh
Date: Fri, 08 Apr 2022 12:26:24 +0000
Message-ID: <167863.patch.bc85d6d9f1c8@nixpkgs.nixlore.dev>
In-Reply-To: <167863@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863/commits/bc85d6d9f1c8ef08700203cd8c83d2370519c7b2
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/setup-etc.pl | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index 3cfdacbb2dd1..4a209b741cd1 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -46,9 +46,9 @@ sub is_static {
     }
 
     if (-d $path) {
-        opendir(my $dir, "$path") or return 0;
-        my @names = readdir($dir) or die("Failed reading directory `$dir`");
-        closedir($dir);
+        opendir(my $dh, $path) or return 0;
+        my @names = readdir($dh) or die("Failed reading directory `$dh`");
+        closedir($dh);
 
         foreach my $name (@names) {
             if ($name eq "." || $name eq "..") {
@@ -69,7 +69,7 @@ sub is_static {
 # (where all the NixOS sources live).
 sub cleanup {
     my $filename = $_;
-    if ($File::Find::name eq "/etc/nixos" || $File::Find::name eq "/etc/static") {
+    if ($File::Find::name eq "/etc/nixos" || $File::Find::name eq $static) {
         $File::Find::prune = 1;
         return;
     }
@@ -79,8 +79,8 @@ sub cleanup {
             my $x = $static . substr($File::Find::name, length("/etc/"));
             # Check if symlink is still present in new etc
             if (not (-l $x)) {
-                print(STDERR "removing obsolete symlink ‘$File::Find::name’...\n");
-                unlink("$filename");
+                warn("removing obsolete symlink ‘$File::Find::name’...\n");
+                unlink($filename);
             }
         }
     }
@@ -171,8 +171,8 @@ find(\&make_symlinks, $etc);
 foreach my $fn (@old_copied) {
     if (!defined $created{$fn}) {
         $fn = "/etc/$fn";
-        print(STDERR "removing obsolete file ‘$fn’...\n");
-        unlink("$fn");
+        warn("removing obsolete file ‘$fn’...\n");
+        unlink($fn);
     }
 }
 
