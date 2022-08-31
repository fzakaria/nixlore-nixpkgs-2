From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-generate-config: generate flake.nix alongside configuration.nix
Date: Wed, 31 Aug 2022 01:02:02 +0000
Message-ID: <189048.patch.8199496e6b88@nixpkgs.nixlore.dev>
In-Reply-To: <189048@nixpkgs.nixlore.dev>
References: <189048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189048/commits/8199496e6b88bb973225288e95188192befcd58f
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installer/tools/nixos-generate-config.pl  | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 212b2b3cd23a..8e24958b4d24 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -632,6 +632,18 @@ EOF
     }
 }
 
+my $flakeConfig = <<EOF;
+{
+  outputs = { self, nixpkgs }: {
+    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
+      modules = [
+        ./configuration.nix
+      ];
+    };
+  };
+}
+EOF
+
 if ($showHardwareConfig) {
     print STDOUT $hwConfig;
 } else {
@@ -647,10 +659,13 @@ if ($showHardwareConfig) {
     mkpath($outDir, 0, 0755);
     write_file($fn, $hwConfig);
 
-    # Generate a basic configuration.nix, unless one already exists.
+    # Generate a basic configuration.nix and flake.nix, unless one already exists.
     $fn = "$outDir/configuration.nix";
-    if ($force || ! -e $fn) {
+    my $flakeFn = "$outDir/flake.nix";
+    if ($force || ! -e $fn || ! -e $flakeFn) {
         print STDERR "writing $fn...\n";
+        print STDERR "writing $flakeFn...\n";
+        write_file($flakeFn, $flakeConfig);
 
         my $bootLoaderConfig = "";
         if (-e "/sys/firmware/efi/efivars") {
@@ -693,6 +708,7 @@ EOF
         print STDERR "For more hardware-specific settings, see https://github.com/NixOS/nixos-hardware.\n"
     } else {
         print STDERR "warning: not overwriting existing $fn\n";
+        print STDERR "warning: not overwriting existing $flakeFn\n";
     }
 }
 
