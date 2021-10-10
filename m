From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] nixos/switch-to-configuration: Use early return
Date: Sun, 10 Oct 2021 16:20:22 +0000
Message-ID: <141192.patch.047aa1a0e9ec@nixpkgs.nixlore.dev>
In-Reply-To: <141192@nixpkgs.nixlore.dev>
References: <141192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141192/commits/047aa1a0e9ec382ab21dea73820edd1642350215
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../activation/switch-to-configuration.pl     | 57 ++++++++++---------
 1 file changed, 30 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index 2d38af41985c..ad69447f9403 100644
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -190,41 +190,44 @@ sub handleModifiedUnit {
                     }
                 }
             }
+
             # Don't do the rest of this for socket-activated units
             # because we handled these above where we stop the unit.
             # Since only services can be socket-activated, the
             # following condition always evaluates to `true` for
             # non-service units.
-            if (!$socketActivated) {
-                # If we are restarting a socket, also stop the corresponding
-                # service. This is required because restarting a socket
-                # when the service is already activated fails.
-                if ($unit =~ /\.socket$/) {
-                    my $service = $unitInfo->{Service} // "";
-                    if ($service eq "") {
-                        $service = "$baseName.service";
-                    }
-                    if (defined $activePrev->{$service}) {
-                        $unitsToStop->{$service} = 1;
-                    }
+            if ($socketActivated) {
+                return;
+            }
+
+            # If we are restarting a socket, also stop the corresponding
+            # service. This is required because restarting a socket
+            # when the service is already activated fails.
+            if ($unit =~ /\.socket$/) {
+                my $service = $unitInfo->{Service} // "";
+                if ($service eq "") {
+                    $service = "$baseName.service";
+                }
+                if (defined $activePrev->{$service}) {
+                    $unitsToStop->{$service} = 1;
+                }
+                $unitsToRestart->{$unit} = 1;
+                recordUnit($restartListFile, $unit);
+            } else {
+                # Always restart non-services instead of stopping and starting them
+                # because it doesn't make sense to stop them with a config from
+                # the old evaluation.
+                if (!boolIsTrue($unitInfo->{'X-StopIfChanged'} // "yes") || $unit !~ /\.service$/) {
+                    # This unit should be restarted instead of
+                    # stopped and started.
                     $unitsToRestart->{$unit} = 1;
                     recordUnit($restartListFile, $unit);
                 } else {
-                    # Always restart non-services instead of stopping and starting them
-                    # because it doesn't make sense to stop them with a config from
-                    # the old evaluation.
-                    if (!boolIsTrue($unitInfo->{'X-StopIfChanged'} // "yes") || $unit !~ /\.service$/) {
-                        # This unit should be restarted instead of
-                        # stopped and started.
-                        $unitsToRestart->{$unit} = 1;
-                        recordUnit($restartListFile, $unit);
-                    } else {
-                        # We write to a file to ensure that the
-                        # service gets restarted if we're interrupted.
-                        $unitsToStart->{$unit} = 1;
-                        recordUnit($startListFile, $unit);
-                        $unitsToStop->{$unit} = 1;
-                    }
+                    # We write to a file to ensure that the
+                    # service gets restarted if we're interrupted.
+                    $unitsToStart->{$unit} = 1;
+                    recordUnit($startListFile, $unit);
+                    $unitsToStop->{$unit} = 1;
                 }
             }
         }
