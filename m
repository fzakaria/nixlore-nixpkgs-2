From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/switch-to-configuration: Allow third-party restarts
Date: Thu, 02 Sep 2021 07:36:46 +0000
Message-ID: <136443.patch.b809abe4e96f@nixpkgs.nixlore.dev>
In-Reply-To: <136443@nixpkgs.nixlore.dev>
References: <136443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136443/commits/b809abe4e96f0dc40138a0928576b8cefbc79deb
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reorders the activation script and the parsing of the files in
/run/systemd so the script is run first.

This way, activation scripts (like
[sops-nix](https://github.com/Mic92/sops-nix)) can add to the services
to be restarted by writing to /run/systemd/{start,restart,reload}-list.
---
 .../system/activation/switch-to-configuration.pl   | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index dd391c8b5d78..9f85e197d821 100644
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -136,6 +136,14 @@ sub fingerprintUnit {
     return abs_path($s) . (-f "${s}.d/overrides.conf" ? " " . abs_path "${s}.d/overrides.conf" : "");
 }
 
+# Activate the new configuration (i.e., update /etc, make accounts,
+# and so on).
+if ($action ne "dry-activate") {
+    my $res = 0;
+    print STDERR "activating the configuration...\n";
+    system("$out/activate", "$out") == 0 or $res = 2;
+}
+
 # Figure out what units need to be stopped, started, restarted or reloaded.
 my (%unitsToStop, %unitsToSkip, %unitsToStart, %unitsToRestart, %unitsToReload);
 
@@ -383,12 +391,6 @@ if (scalar (keys %unitsToStop) > 0) {
 print STDERR "NOT restarting the following changed units: ", join(", ", sort(keys %unitsToSkip)), "\n"
     if scalar(keys %unitsToSkip) > 0;
 
-# Activate the new configuration (i.e., update /etc, make accounts,
-# and so on).
-my $res = 0;
-print STDERR "activating the configuration...\n";
-system("$out/activate", "$out") == 0 or $res = 2;
-
 # Restart systemd if necessary. Note that this is done using the
 # current version of systemd, just in case the new one has trouble
 # communicating with the running pid 1.
