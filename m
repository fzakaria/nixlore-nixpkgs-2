From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/27] nixos/setup-etc: Replace all unless occurences with if
Date: Fri, 08 Apr 2022 12:26:09 +0000
Message-ID: <167863.patch.e54065beccac@nixpkgs.nixlore.dev>
In-Reply-To: <167863@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863/commits/e54065beccac25d181299efc303a1a7dfc3efcff
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/setup-etc.pl | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index dad801374b72..3ca84ec2b029 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -48,7 +48,7 @@ sub isStatic {
 
         foreach my $name (@names) {
             next if $name eq "." || $name eq "..";
-            unless (isStatic("$path/$name")) {
+            if (not (isStatic("$path/$name"))) {
                 return 0;
             }
         }
@@ -71,7 +71,7 @@ sub cleanup {
         my $target = readlink $_;
         if (substr($target, 0, length $static) eq $static) {
             my $x = $static . substr($File::Find::name, length "/etc/");
-            unless (-l $x) {
+            if (not (-l $x)) {
                 print STDERR "removing obsolete symlink ‘$File::Find::name’...\n";
                 unlink "$_";
             }
@@ -122,8 +122,15 @@ sub link {
             my $uid = read_file("$_.uid"); chomp $uid;
             my $gid = read_file("$_.gid"); chomp $gid;
             copy "$static/$fn", "$target.tmp" or warn;
-            $uid = getpwnam $uid unless $uid =~ /^\+/;
-            $gid = getgrnam $gid unless $gid =~ /^\+/;
+
+            # uid could either be an uid or an username, this gets the uid
+            if ($uid !~ /^\+/) {
+                $uid = getpwnam $uid;
+            }
+            if ($gid !~ /^\+/) {
+                $gid = getgrnam $gid;
+            }
+
             chown int($uid), int($gid), "$target.tmp" or warn;
             chmod oct($mode), "$target.tmp" or warn;
             unless (rename "$target.tmp", $target) {
