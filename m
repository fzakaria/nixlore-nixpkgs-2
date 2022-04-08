From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/27] nixos/setup-etc: Use three args open
Date: Fri, 08 Apr 2022 12:26:12 +0000
Message-ID: <167863.patch.e98bae787027@nixpkgs.nixlore.dev>
In-Reply-To: <167863@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863/commits/e98bae787027c7e34a9c8d73e956b0c3764e87d4
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/setup-etc.pl | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index 998f460bbb92..6b2cbedc9f7d 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -85,7 +85,7 @@ find(\&cleanup, "/etc");
 
 # Use /etc/.clean to keep track of copied files.
 my @old_copied = read_file("/etc/.clean", chomp => 1, err_mode => 'quiet');
-open CLEAN, ">>/etc/.clean" or die("Couldn't open /etc/.clean");
+open(my $clean, ">>", "/etc/.clean") or die("Couldn't open /etc/.clean");
 
 
 # For every file in the etc tree, create a corresponding symlink in
@@ -140,7 +140,7 @@ sub link {
             }
         }
         push @copied, $fn;
-        print CLEAN "$fn\n";
+        print $clean "$fn\n";
     } elsif (-l "$_") {
         atomic_symlink "$static/$fn", $target or warn "could not create symlink $target";
     }
@@ -161,11 +161,11 @@ foreach my $fn (@old_copied) {
 
 
 # Rewrite /etc/.clean.
-close CLEAN or die("Couldn't close /etc/.clean");
+close($clean) or die("Couldn't close /etc/.clean");
 write_file("/etc/.clean", map { "$_\n" } sort @copied);
 
 # Create /etc/NIXOS tag if not exists.
 # When /etc is not on a persistent filesystem, it will be wiped after reboot,
 # so we need to check and re-create it during activation.
-open TAG, ">>/etc/NIXOS" or die("Couldn't create /etc/NIXOS");
-close $TAG or die ("Couldn't close /etc/NIXOS");
+open(my $TAG, ">>", "/etc/NIXOS") or die("Couldn't create /etc/NIXOS");
+close($TAG) or die ("Couldn't close /etc/NIXOS");
