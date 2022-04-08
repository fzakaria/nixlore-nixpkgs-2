From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/27] nixos/setup-etc: Add some comments
Date: Fri, 08 Apr 2022 12:26:22 +0000
Message-ID: <167863.patch.85b1c033957d@nixpkgs.nixlore.dev>
In-Reply-To: <167863@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863/commits/85b1c033957d6b82a398269e4aac36c8bdbc0d12
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/setup-etc.pl | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index cbaaaffc39bb..6eba1df841f0 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -15,6 +15,7 @@ if ($etc eq "") {
 }
 my $static = "/etc/static";
 
+# Create a symlink atomically from argument 2 -> argument 1
 sub atomic_symlink {
     my ($source, $target) = @_;
     my $tmp = "$target.tmp";
@@ -76,6 +77,7 @@ sub cleanup {
         my $target = readlink($filename);
         if (substr($target, 0, length($static)) eq $static) {
             my $x = $static . substr($File::Find::name, length("/etc/"));
+            # Check if symlink is still present in new etc
             if (not (-l $x)) {
                 print(STDERR "removing obsolete symlink ‘$File::Find::name’...\n");
                 unlink("$filename");
@@ -129,6 +131,7 @@ sub make_symlinks {
         }
     }
 
+    # This will set uid/gid if the options were set in the nix config
     if (-e "$path_to_file.mode") {
         chomp(my $mode = read_file("$path_to_file.mode"));
         if ($mode eq "direct-symlink") {
