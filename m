From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] improve: command-not-found print `--run` with `nix-shell -p`
Date: Wed, 02 Feb 2022 11:15:28 +0000
Message-ID: <157836.patch.059a6b48ff35@nixpkgs.nixlore.dev>
In-Reply-To: <157836@nixpkgs.nixlore.dev>
References: <157836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157836/commits/059a6b48ff35cdc3378c6d8b39abbfd4d41c0fa6
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../programs/command-not-found/command-not-found.pl  | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/programs/command-not-found/command-not-found.pl b/nixos/modules/programs/command-not-found/command-not-found.pl
index 220d057b7f4f..a834847606ad 100644
--- a/nixos/modules/programs/command-not-found/command-not-found.pl
+++ b/nixos/modules/programs/command-not-found/command-not-found.pl
@@ -7,6 +7,7 @@ use String::ShellQuote;
 use Config;
 
 my $program = $ARGV[0];
+my $cmd = shell_quote("exec", @ARGV);
 
 my $dbPath = "@dbPath@";
 
@@ -26,20 +27,19 @@ if (!defined $res || scalar @$res == 0) {
 } elsif (scalar @$res == 1) {
     my $package = @$res[0]->{package};
     if ($ENV{"NIX_AUTO_RUN"} // "") {
-        exec("nix-shell", "-p", $package, "--run", shell_quote("exec", @ARGV));
+        exec("nix-shell", "-p", $package, "--run", $cmd);
     } else {
         print STDERR <<EOF;
-The program '$program' is not in your PATH. You can make it available in an
-ephemeral shell by typing:
-  nix-shell -p $package
+The program '$program' is not in your PATH. You can run it by typing:
+  nix-shell -p $package --run \"$cmd\"
 EOF
     }
 } else {
     print STDERR <<EOF;
 The program '$program' is not in your PATH. It is provided by several packages.
-You can make it available in an ephemeral shell by typing one of the following:
+You can run it by typing one of the following:
 EOF
-    print STDERR "  nix-shell -p $_->{package}\n" foreach @$res;
+    print STDERR "  nix-shell -p $_->{package} --run \"$cmd\"\n" foreach @$res;
 }
 
 exit 127;
