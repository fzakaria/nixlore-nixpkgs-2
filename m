From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/27] nixos/setup-etc: Nicer use of chomp
Date: Fri, 08 Apr 2022 12:26:14 +0000
Message-ID: <167863.patch.077e4ca28ae4@nixpkgs.nixlore.dev>
In-Reply-To: <167863@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863/commits/077e4ca28ae4f983d78e011623fd7a7d806f47d5
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/setup-etc.pl | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index bbb14dc6013a..d68e670213c3 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -115,12 +115,12 @@ sub link {
     }
 
     if (-e "$_.mode") {
-        my $mode = read_file("$_.mode"); chomp $mode;
+        chomp(my $mode = read_file("$_.mode"));
         if ($mode eq "direct-symlink") {
             atomic_symlink readlink("$static/$fn"), $target or warn "could not create symlink $target";
         } else {
-            my $uid = read_file("$_.uid"); chomp $uid;
-            my $gid = read_file("$_.gid"); chomp $gid;
+            my $uid = read_file("$_.uid", { chomp => 1 });
+            my $gid = read_file("$_.gid", { chomp => 1 });
             copy "$static/$fn", "$target.tmp" or warn;
 
             # uid could either be an uid or an username, this gets the uid
