From: "Ryan Gibb" <ryan@gibbr.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] command-not-found: flake support refactor
Date: Mon, 22 Aug 2022 14:54:04 +0000
Message-ID: <187894.patch.14bd564e4071@nixpkgs.nixlore.dev>
In-Reply-To: <187894@nixpkgs.nixlore.dev>
References: <187894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187894/commits/14bd564e407158510d65deaecaa2a91894f48087
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

move `nix-shell`/`nix shell` call into function
---
 .../command-not-found/command-not-found.pl    | 26 +++++++++----------
 1 file changed, 12 insertions(+), 14 deletions(-)
 mode change 100644 => 100755 nixos/modules/programs/command-not-found/command-not-found.pl

diff --git a/nixos/modules/programs/command-not-found/command-not-found.pl b/nixos/modules/programs/command-not-found/command-not-found.pl
old mode 100644
new mode 100755
index 5ab5cf99c141..805999247903
--- a/nixos/modules/programs/command-not-found/command-not-found.pl
+++ b/nixos/modules/programs/command-not-found/command-not-found.pl
@@ -23,6 +23,16 @@ my $res = $dbh->selectall_arrayref(
 
 my $len = !defined $res ? 0 : scalar @$res;
 
+sub nix_shell_run {
+    my ($package, $ARGV) = @_;
+    if ($ENV{"NIX_AUTO_RUN_FLAKE"} // "") {
+        # relies on flake registry
+        exec("nix", "shell", "nixpkgs#" . $package, "--command", shell_quote("exec", @ARGV));
+    } else {
+        exec("nix-shell", "-p", $package, "--run", shell_quote("exec", @ARGV));
+    }
+}
+
 if ($len == 0) {
     print STDERR "$program: command not found\n";
 } elsif ($len == 1) {
@@ -39,12 +49,7 @@ if ($len == 0) {
                 }
             }
         }
-        if ($ENV{"NIX_AUTO_RUN_FLAKE"} // "") {
-            # relies on flake registry
-            exec("nix", "shell", "nixpkgs#" . $package, "--command", shell_quote(@ARGV));
-        } else {
-            exec("nix-shell", "-p", $package, "--run", shell_quote("exec", @ARGV));
-        }
+        nix_shell_run($package, $ARGV);
     } else {
         print STDERR <<EOF;
 The program '$program' is not in your PATH. You can make it available in an
@@ -66,14 +71,7 @@ EOF
             # so we start from 1
             $choice = <STDIN> + 0;
             if (1 <= $choice && $choice <= $len) {
-                if ($ENV{"NIX_AUTO_RUN_FLAKE"} // "") {
-                    # relies on flake registry
-                    exec("nix", "shell", "nixpkgs#" . @$res[$choice - 1]->{package},
-                        "--command", shell_quote(@ARGV));
-                } else {
-                    exec("nix-shell", "-p", @$res[$choice - 1]->{package},
-                        "--run", shell_quote("exec", @ARGV));
-                }
+                nix_shell_run(@$res[$choice - 1]->{package}, $ARGV);
             }
         }
     } else {
