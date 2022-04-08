From: "Max Hausch" <github@hausch.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/27] nixos/setup-etc: Introduce try/catch/die where possible
Date: Fri, 08 Apr 2022 12:26:31 +0000
Message-ID: <167863.patch.2ab0ad6f9ec4@nixpkgs.nixlore.dev>
In-Reply-To: <167863@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863/commits/2ab0ad6f9ec4d282370adcec6cb366c28b6bb375
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/setup-etc.pl | 166 +++++++++++++++-----------
 1 file changed, 96 insertions(+), 70 deletions(-)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index 6a9e8b23c201..6a4d0d07fb8d 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -2,7 +2,7 @@
 
 use v5.34;
 use warnings;
-use experimental qw(signatures);
+use experimental qw(try signatures);
 
 use File::Basename qw(dirname);
 use File::Copy qw(copy);
@@ -15,24 +15,31 @@ if ($etc eq "") {
     die("This script must be called with an argument which expresses the new /etc directory in the nix store");
 }
 my $static = "/etc/static";
+my @cleanup_errors;
+my @symlink_errors;
+
 
 # Create a symlink atomically from argument 2 -> argument 1
 sub atomic_symlink ($source, $target) {
     my $tmp = "$target.tmp";
     unlink($tmp);
-    symlink($source, $tmp) or return 0;
-    if (rename($tmp, $target)) {
-        return 1;
-    } else {
-        unlink($tmp);
-        return 0;
+    if (-e $tmp) {
+        die("Failed to remove `$tmp` file before linking");
     }
+    symlink($source, $tmp) or die("Failed to create symlink `$tmp` -> `$source`: $!");
+    rename($tmp, $target) or die("Failed to move `$tmp` -> `$target`: $!");
 }
 
 
 # Atomically update /etc/static to point at the etc files of the
 # current configuration.
-atomic_symlink($etc, $static) or die("Failed to create symlink for /etc");
+try {
+    atomic_symlink($etc, $static);
+}
+catch ($e) {
+    die("Failed to create symlink for /etc: $e");
+}
+
 
 # Returns 1 if the argument points to the files in /etc/static.  That
 # means either argument is a symlink to a file in /etc/static or a
@@ -63,25 +70,35 @@ sub is_static ($path) {
 sub cleanup {
     my $filename = $_;
 
-    if ($File::Find::name eq "/etc/nixos" || $File::Find::name eq $static) {
-        $File::Find::prune = 1;
-        return;
-    }
-    if (-l $filename) {
-        my $target = readlink($filename);
-        if (substr($target, 0, length($static)) eq $static) {
-            my $x = $static . substr($File::Find::name, length("/etc/"));
-            # Check if symlink is still present in new etc
-            if (not (-l $x)) {
-                warn("removing obsolete symlink ‘$File::Find::name’...\n");
-                unlink($filename);
+    try {
+        if ($File::Find::name eq "/etc/nixos" || $File::Find::name eq $static) {
+            $File::Find::prune = 1;
+            return;
+        }
+        if (-l $filename) {
+            my $target = readlink($filename);
+            if (substr($target, 0, length($static)) eq $static) {
+                my $x = $static . substr($File::Find::name, length("/etc/"));
+                # Check if symlink is still present in new etc
+                if (not (-l $x)) {
+                    warn("removing obsolete symlink ‘$File::Find::name’...\n");
+                    unlink($filename) or die("Failed to remove `$filename`: $!");
+                }
             }
         }
+        return;
+    }
+    catch ($e) {
+        push(@cleanup_errors, $e);
     }
-    return;
 }
 
 find(\&cleanup, "/etc");
+if (@cleanup_errors) {
+    warn("Something went wrong while removing dangling symlinks:");
+    warn(map({ "- $_\n" } @cleanup_errors));
+    warn("Please remove these symlinks manually to prevent security implications.");
+}
 
 
 # Use /etc/.clean to keep track of copied files.
@@ -97,64 +114,65 @@ my @copied;
 sub make_symlinks {
     my $path_to_file = $_;
 
-    # This is needed to avoid a warning if we take the substr of the first
-    # directory, i.e., the /nix/store/.../etc itself
-    if (length($File::Find::name) == length($etc)) {
-        return;
-    }
-
-    # Strip away /nix/store/<hash>-etc/etc/ from filename
-    my $fn = substr($File::Find::name, length($etc) + 1) or return;
-
-    # nixos-enter sets up /etc/resolv.conf as a bind mount, so skip it.
-    if ($fn eq "resolv.conf" and $ENV{'IN_NIXOS_ENTER'}) {
-        return;
-    }
+    try {
+        # This is needed to avoid a warning if we take the substr of the first
+        # directory, i.e., the /nix/store/.../etc itself
+        if (length($File::Find::name) == length($etc)) {
+            return;
+        }
 
-    my $target = "/etc/$fn";
-    make_path(dirname($target));
-    $created{$fn} = 1;
+        # Strip away /nix/store/<hash>-etc/etc/ from filename
+        my $fn = substr($File::Find::name, length($etc) + 1) or return;
 
-    # Rename doesn't work if target is directory.
-    if (-l $path_to_file && -d $target) {
-        if (is_static($target)) {
-            rmtree($target) or warn("Failed to remove $target");
-        } else {
-            warn("$target directory contains user files. Symlinking may fail.");
+        # nixos-enter sets up /etc/resolv.conf as a bind mount, so skip it.
+        if ($fn eq "resolv.conf" and $ENV{'IN_NIXOS_ENTER'}) {
+            return;
         }
-    }
 
-    # This will set uid/gid if the options were set in the nix config
-    if (-e "$path_to_file.mode") {
-        chomp(my $mode = read_file("$path_to_file.mode"));
-        if ($mode eq "direct-symlink") {
-            atomic_symlink(readlink("$static/$fn"), $target) or warn("Failed to symlink `$target`");
-        } else {
-            my $uid = read_file("$path_to_file.uid", { chomp => 1 });
-            my $gid = read_file("$path_to_file.gid", { chomp => 1 });
-            copy("$static/$fn", "$target.tmp") or warn("Copy failed: $!");
-
-            # uid could either be an uid or an username, this gets the uid
-            if ($uid !~ /^\+/) {
-                $uid = getpwnam($uid) or warn("No user with name `$uid` found!");
-            }
-            if ($gid !~ /^\+/) {
-                $gid = getgrnam($gid) or warn("No group with name `$uid` found!");
+        my $target = "/etc/$fn";
+        make_path(dirname($target));
+        $created{$fn} = 1;
+
+        # Rename doesn't work if target is directory.
+        if (-l $path_to_file && -d $target) {
+            if (is_static($target)) {
+                rmtree($target) or die("Failed to remove directory `$target`: $!");
+            } else {
+                warn("$target directory contains user files. Symlinking may fail.");
             }
+        }
 
-            chown(int($uid), int($gid), "$target.tmp") or warn("Chowning `$target` failed");
-            chmod(oct($mode), "$target.tmp") or warn("Chmod of `$target` failed");
-            unless (rename("$target.tmp", $target)) {
-                warn("Moving of `$target` failed");
-                unlink("$target.tmp");
+        # This will set uid/gid if the options were set in the nix config
+        if (-e "$path_to_file.mode") {
+            chomp(my $mode = read_file("$path_to_file.mode"));
+            if ($mode eq "direct-symlink") {
+                atomic_symlink(readlink("$static/$fn"), $target) or warn("Failed to symlink `$target`");
+            } else {
+                my $uid = read_file("$path_to_file.uid", { chomp => 1 });
+                my $gid = read_file("$path_to_file.gid", { chomp => 1 });
+                copy("$static/$fn", "$target.tmp") or warn("Copy failed: $!");
+
+                # uid could either be an uid or an username, this gets the uid
+                if ($uid !~ /^\+/) {
+                    $uid = getpwnam($uid) or warn("No user with name `$uid` found!");
+                }
+                if ($gid !~ /^\+/) {
+                    $gid = getgrnam($gid) or warn("No group with name `$uid` found!");
+                }
+
+                chown(int($uid), int($gid), "$target.tmp") or die("Chowning `$target` failed: $!");
+                chmod(oct($mode), "$target.tmp") or die("Chmod of `$target` failed: $!");
+                rename("$target.tmp", $target) or die("Moving of `$target` failed: $!");
             }
+            push(@copied, $fn);
+        } elsif (-l $path_to_file) {
+            atomic_symlink("$static/$fn", $target) or warn("Atomic symlink failed for `$target`");
         }
-        push(@copied, $fn);
-    } elsif (-l $path_to_file) {
-        atomic_symlink("$static/$fn", $target) or warn("Atomic symlink failed for `$target`");
+        return;
+    }
+    catch ($e) {
+        push(@symlink_errors, $e);
     }
-
-    return;
 }
 
 find(\&make_symlinks, $etc);
@@ -178,3 +196,11 @@ write_file("/etc/.clean", { atomic => 1 }, map({ "$_\n" } sort @copied));
 # When /etc is not on a persistent filesystem, it will be wiped after reboot,
 # so we need to check and re-create it during activation.
 write_file("/etc/NIXOS", { append => 1 }) or die("Couldn't create /etc/NIXOS");
+
+
+if (@symlink_errors) {
+    warn("Something went wrong while setting up the new /etc directory:");
+    warn(map({ "- $_\n" } @symlink_errors));
+    warn("The system is left in a potentially unsafe state!");
+    exit 1;
+}
