From: "Ryan Gibb" <ryan@gibbr.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] command-not-found: fix `nix shell` invocation
Date: Mon, 22 Aug 2022 14:54:05 +0000
Message-ID: <187894.patch.a0ccd3e4116b@nixpkgs.nixlore.dev>
In-Reply-To: <187894@nixpkgs.nixlore.dev>
References: <187894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187894/commits/a0ccd3e4116bcc6f3a5d020ccfddec9256362f84
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by removing `shell_quote` around `$ARGV`
---
 nixos/modules/programs/command-not-found/command-not-found.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/command-not-found/command-not-found.pl b/nixos/modules/programs/command-not-found/command-not-found.pl
index 805999247903..c7520b042efe 100755
--- a/nixos/modules/programs/command-not-found/command-not-found.pl
+++ b/nixos/modules/programs/command-not-found/command-not-found.pl
@@ -27,7 +27,7 @@ sub nix_shell_run {
     my ($package, $ARGV) = @_;
     if ($ENV{"NIX_AUTO_RUN_FLAKE"} // "") {
         # relies on flake registry
-        exec("nix", "shell", "nixpkgs#" . $package, "--command", shell_quote("exec", @ARGV));
+        exec("nix", "shell", "nixpkgs#" . $package, "--command", @ARGV);
     } else {
         exec("nix-shell", "-p", $package, "--run", shell_quote("exec", @ARGV));
     }
