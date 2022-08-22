From: "Ryan Gibb" <ryan@gibbr.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] command-not-found: flake support
Date: Mon, 22 Aug 2022 14:54:03 +0000
Message-ID: <187894.patch.8adec1d1d727@nixpkgs.nixlore.dev>
In-Reply-To: <187894@nixpkgs.nixlore.dev>
References: <187894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187894/commits/8adec1d1d727fbb6d632c231242a3f71435f7df4
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if `NIX_AUTO_RUN_FLAKE` is set, `command-not-found` will use `nix shell` instead of `nix-shell`
---
 .../command-not-found/command-not-found.pl      | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/command-not-found/command-not-found.pl b/nixos/modules/programs/command-not-found/command-not-found.pl
index 72e246c81ae9..5ab5cf99c141 100644
--- a/nixos/modules/programs/command-not-found/command-not-found.pl
+++ b/nixos/modules/programs/command-not-found/command-not-found.pl
@@ -39,7 +39,12 @@ if ($len == 0) {
                 }
             }
         }
-        exec("nix-shell", "-p", $package, "--run", shell_quote("exec", @ARGV));
+        if ($ENV{"NIX_AUTO_RUN_FLAKE"} // "") {
+            # relies on flake registry
+            exec("nix", "shell", "nixpkgs#" . $package, "--command", shell_quote(@ARGV));
+        } else {
+            exec("nix-shell", "-p", $package, "--run", shell_quote("exec", @ARGV));
+        }
     } else {
         print STDERR <<EOF;
 The program '$program' is not in your PATH. You can make it available in an
@@ -61,8 +66,14 @@ EOF
             # so we start from 1
             $choice = <STDIN> + 0;
             if (1 <= $choice && $choice <= $len) {
-                exec("nix-shell", "-p", @$res[$choice - 1]->{package},
-                    "--run", shell_quote("exec", @ARGV));
+                if ($ENV{"NIX_AUTO_RUN_FLAKE"} // "") {
+                    # relies on flake registry
+                    exec("nix", "shell", "nixpkgs#" . @$res[$choice - 1]->{package},
+                        "--command", shell_quote(@ARGV));
+                } else {
+                    exec("nix-shell", "-p", @$res[$choice - 1]->{package},
+                        "--run", shell_quote("exec", @ARGV));
+                }
             }
         }
     } else {
