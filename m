From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/27] nixos/setup-etc: Use read_dir instead of readdir
Date: Fri, 08 Apr 2022 12:26:28 +0000
Message-ID: <167863.patch.40ee0cac5cbc@nixpkgs.nixlore.dev>
In-Reply-To: <167863@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863/commits/40ee0cac5cbc877dd1a31bdd54a9d15ac9cc5d40
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/setup-etc.pl | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index 417b850a4ac4..d80eddd01e9c 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -8,7 +8,7 @@ use File::Basename qw(dirname);
 use File::Copy qw(copy);
 use File::Find qw(find);
 use File::Path qw(make_path rmtree);
-use File::Slurp qw(read_file write_file);
+use File::Slurp qw(read_file write_file read_dir);
 
 my $etc = $ARGV[0];
 if ($etc eq "") {
@@ -44,14 +44,8 @@ sub is_static ($path) {
     }
 
     if (-d $path) {
-        opendir(my $dh, $path) or return 0;
-        my @names = readdir($dh) or die("Failed reading directory `$dh`");
-        closedir($dh);
-
+        my @names = read_dir($path);
         foreach my $name (@names) {
-            if ($name eq "." || $name eq "..") {
-                next;
-            }
             if (not (is_static("$path/$name"))) {
                 return 0;
             }
@@ -64,7 +58,8 @@ sub is_static ($path) {
 # Remove dangling symlinks that point to /etc/static.  These are
 # configuration files that existed in a previous configuration but not
 # in the current one.  For efficiency, don't look under /etc/nixos
-# (where all the NixOS sources live).
+# (where all the NixOS sources live) and /etc/static which is what we're
+# comparing to anyway.
 sub cleanup {
     my $filename = $_;
 
@@ -117,7 +112,7 @@ sub make_symlinks {
     }
 
     my $target = "/etc/$fn";
-    File::Path::make_path(dirname($target));
+    make_path(dirname($target));
     $created{$fn} = 1;
 
     # Rename doesn't work if target is directory.
