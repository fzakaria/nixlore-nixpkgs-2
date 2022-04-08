From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/27] nixos/setup-etc: Write cleanfile only once, atomically
Date: Fri, 08 Apr 2022 12:26:23 +0000
Message-ID: <167863.patch.4479e53b6581@nixpkgs.nixlore.dev>
In-Reply-To: <167863@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863/commits/4479e53b6581cbd24b2a60f03f02966a71ae1622
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/setup-etc.pl | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index 6eba1df841f0..3cfdacbb2dd1 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -92,7 +92,6 @@ find(\&cleanup, "/etc");
 
 # Use /etc/.clean to keep track of copied files.
 my @old_copied = read_file("/etc/.clean", chomp => 1, err_mode => 'quiet');
-open(my $clean, ">>", "/etc/.clean") or die("Couldn't open /etc/.clean");
 
 
 # For every file in the etc tree, create a corresponding symlink in
@@ -157,7 +156,6 @@ sub make_symlinks {
             }
         }
         push(@copied, $fn);
-        print($clean "$fn\n");
     } elsif (-l "$path_to_file") {
         atomic_symlink("$static/$fn", $target) or warn("could not create symlink $target");
     }
@@ -180,8 +178,7 @@ foreach my $fn (@old_copied) {
 
 
 # Rewrite /etc/.clean.
-close($clean) or die("Couldn't close /etc/.clean");
-write_file("/etc/.clean", map({ "$_\n" } sort @copied));
+write_file("/etc/.clean", { atomic => 1 }, map({ "$_\n" } sort @copied));
 
 # Create /etc/NIXOS tag if not exists.
 # When /etc is not on a persistent filesystem, it will be wiped after reboot,
