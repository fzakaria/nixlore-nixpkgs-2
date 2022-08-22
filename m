From: "Ryan Gibb" <ryan@gibbr.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] command-not-found: change `ARGV` from perl scalar ($) to array (@)
Date: Mon, 22 Aug 2022 14:54:06 +0000
Message-ID: <187894.patch.8527c0f1df78@nixpkgs.nixlore.dev>
In-Reply-To: <187894@nixpkgs.nixlore.dev>
References: <187894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187894/commits/8527c0f1df7841bb553bb827775c2108e64dc5ee
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/programs/command-not-found/command-not-found.pl | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/command-not-found/command-not-found.pl b/nixos/modules/programs/command-not-found/command-not-found.pl
index c7520b042efe..919370ef8c08 100755
--- a/nixos/modules/programs/command-not-found/command-not-found.pl
+++ b/nixos/modules/programs/command-not-found/command-not-found.pl
@@ -24,7 +24,7 @@ my $res = $dbh->selectall_arrayref(
 my $len = !defined $res ? 0 : scalar @$res;
 
 sub nix_shell_run {
-    my ($package, $ARGV) = @_;
+    my ($package, @ARGV) = @_;
     if ($ENV{"NIX_AUTO_RUN_FLAKE"} // "") {
         # relies on flake registry
         exec("nix", "shell", "nixpkgs#" . $package, "--command", @ARGV);
@@ -49,7 +49,7 @@ if ($len == 0) {
                 }
             }
         }
-        nix_shell_run($package, $ARGV);
+        nix_shell_run($package, @ARGV);
     } else {
         print STDERR <<EOF;
 The program '$program' is not in your PATH. You can make it available in an
@@ -71,7 +71,7 @@ EOF
             # so we start from 1
             $choice = <STDIN> + 0;
             if (1 <= $choice && $choice <= $len) {
-                nix_shell_run(@$res[$choice - 1]->{package}, $ARGV);
+                nix_shell_run(@$res[$choice - 1]->{package}, @ARGV);
             }
         }
     } else {
