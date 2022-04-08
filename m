From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/27] nixos/setup-etc: Add more texts to warnings
Date: Fri, 08 Apr 2022 12:26:25 +0000
Message-ID: <167863.patch.effae55c98c0@nixpkgs.nixlore.dev>
In-Reply-To: <167863@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863/commits/effae55c98c0a68c558c5e9607502d3b2c210bdf
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/setup-etc.pl | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index 4a209b741cd1..0f8f01e2b7b1 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -134,11 +134,11 @@ sub make_symlinks {
     if (-e "$path_to_file.mode") {
         chomp(my $mode = read_file("$path_to_file.mode"));
         if ($mode eq "direct-symlink") {
-            atomic_symlink(readlink("$static/$fn"), $target) or warn("could not create symlink $target");
+            atomic_symlink(readlink("$static/$fn"), $target) or warn("Failed to symlink `$target`");
         } else {
             my $uid = read_file("$path_to_file.uid", { chomp => 1 });
             my $gid = read_file("$path_to_file.gid", { chomp => 1 });
-            copy("$static/$fn", "$target.tmp") or warn;
+            copy("$static/$fn", "$target.tmp") or warn("Copy failed: $!");
 
             # uid could either be an uid or an username, this gets the uid
             if ($uid !~ /^\+/) {
@@ -148,16 +148,16 @@ sub make_symlinks {
                 $gid = getgrnam($gid);
             }
 
-            chown(int($uid), int($gid), "$target.tmp") or warn;
-            chmod(oct($mode), "$target.tmp") or warn;
+            chown(int($uid), int($gid), "$target.tmp") or warn("Chowning `$target` failed");
+            chmod(oct($mode), "$target.tmp") or warn("Chmod of `$target` failed");
             unless (rename("$target.tmp", $target)) {
-                warn("could not create target $target");
+                warn("Moving of `$target` failed");
                 unlink("$target.tmp");
             }
         }
         push(@copied, $fn);
-    } elsif (-l "$path_to_file") {
-        atomic_symlink("$static/$fn", $target) or warn("could not create symlink $target");
+    } elsif (-l $path_to_file) {
+        atomic_symlink("$static/$fn", $target) or warn("Atomic symlink failed for `$target`");
     }
 
     return;
@@ -172,7 +172,7 @@ foreach my $fn (@old_copied) {
     if (!defined $created{$fn}) {
         $fn = "/etc/$fn";
         warn("removing obsolete file ‘$fn’...\n");
-        unlink($fn);
+        unlink($fn) or warn("Couldn't remove $fn");
     }
 }
 
