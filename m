From: "Sean Buckley" <sean.bck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-generate-config: Change how auto-generated swap files are detected
Date: Sat, 24 Oct 2020 05:12:26 +0000
Message-ID: <101529.patch.a33536f53430@nixpkgs.nixlore.dev>
In-Reply-To: <101529@nixpkgs.nixlore.dev>
References: <101529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101529/commits/a33536f5343054cfa514e7a0efacdf2d4c491831
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/swap.nix                 |  6 +++++
 .../installer/tools/nixos-generate-config.pl  | 22 +++++++++----------
 nixos/modules/tasks/filesystems.nix           |  7 ++++++
 3 files changed, 23 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index adb4e2294213..91498084ff32 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -124,6 +124,12 @@ let
         internal = true;
       };
 
+      autoDetected = mkOption {
+        default = false;
+        type = types.bool;
+        internal = true;
+      };
+
     };
 
     config = rec {
diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 54b84521bdff..c268d0d26381 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -322,26 +322,24 @@ push @attrs, "services.xserver.videoDrivers = [ \"$videoDriver\" ];" if $videoDr
 # Generate the swapDevices option from the currently activated swap
 # devices.
 my @swaps = read_file("/proc/swaps", err_mode => 'carp');
+
+my @excludedSwapDevices = ();
+if (open my $fileExcludedSwaps, "<", "/etc/swapDevices-manually-configured") {
+    chomp(@excludedSwapDevices = <$fileExcludedSwaps>);
+    close $fileExcludedSwaps;
+    @excludedSwapDevices = map {findStableDevPath($_)} @excludedSwapDevices;
+}
+
 my @swapDevices;
 if (@swaps) {
     shift @swaps;
     foreach my $swap (@swaps) {
         my @fields = split ' ', $swap;
         my $swapFilename = $fields[0];
-        my $swapType = $fields[1];
         next unless -e $swapFilename;
         my $dev = findStableDevPath $swapFilename;
-        if ($swapType =~ "partition") {
-            # zram devices are more likely created by configuration.nix, so
-            # ignore them here
-            next if ($swapFilename =~ /^\/dev\/zram/);
-            push @swapDevices, "{ device = \"$dev\"; }";
-        } elsif ($swapType =~ "file") {
-            # swap *files* are more likely specified in configuration.nix, so
-            # ignore them here.
-        } else {
-            die "Unsupported swap type: $swapType\n";
-        }
+        next if (grep { $_ eq $dev } @excludedSwapDevices);
+        push @swapDevices, "{ autoDetected = true; device = \"$dev\"; }";
     }
 }
 
diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 3ea67dac7146..6021c6a7f4bc 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -265,6 +265,13 @@ in
         )}
       '';
 
+    # Provide a list of manually configured swap devices to exclude from hardware-configuration.nix
+    environment.etc.swapDevices-manually-configured = {
+      text = concatMapStrings
+        (sw: "${sw.realDevice}\n")
+        (filter (sw: !sw.autoDetected) config.swapDevices);
+    };
+
     # Provide a target that pulls in all filesystems.
     systemd.targets.fs =
       { description = "All File Systems";
