From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/27] nixos/setup-etc: Die if any file access fails
Date: Fri, 08 Apr 2022 12:26:11 +0000
Message-ID: <167863.patch.268bd0828eb8@nixpkgs.nixlore.dev>
In-Reply-To: <167863@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863/commits/268bd0828eb87ac23eaa44634d5ed0d877d8964e
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/setup-etc.pl | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index 6b99e3cdffab..998f460bbb92 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -85,7 +85,7 @@ find(\&cleanup, "/etc");
 
 # Use /etc/.clean to keep track of copied files.
 my @old_copied = read_file("/etc/.clean", chomp => 1, err_mode => 'quiet');
-open CLEAN, ">>/etc/.clean";
+open CLEAN, ">>/etc/.clean" or die("Couldn't open /etc/.clean");
 
 
 # For every file in the etc tree, create a corresponding symlink in
@@ -161,11 +161,11 @@ foreach my $fn (@old_copied) {
 
 
 # Rewrite /etc/.clean.
-close CLEAN;
+close CLEAN or die("Couldn't close /etc/.clean");
 write_file("/etc/.clean", map { "$_\n" } sort @copied);
 
 # Create /etc/NIXOS tag if not exists.
 # When /etc is not on a persistent filesystem, it will be wiped after reboot,
 # so we need to check and re-create it during activation.
-open TAG, ">>/etc/NIXOS";
-close TAG;
+open TAG, ">>/etc/NIXOS" or die("Couldn't create /etc/NIXOS");
+close $TAG or die ("Couldn't close /etc/NIXOS");
