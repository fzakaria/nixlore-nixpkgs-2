From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/switch-to-configuration: Snake-case all subroutines and add comments
Date: Sun, 13 Mar 2022 19:40:06 +0000
Message-ID: <164034.patch.67f84b4b87d3@nixpkgs.nixlore.dev>
In-Reply-To: <164034@nixpkgs.nixlore.dev>
References: <164034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164034/commits/67f84b4b87d3a1df5fc0f23e7fe5db52b5ac030b
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../activation/switch-to-configuration.pl     | 108 ++++++++++--------
 1 file changed, 62 insertions(+), 46 deletions(-)

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index bffa3e2d711e..aeeb60dcd681 100755
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -101,7 +101,10 @@ EOF
 # virtual console 1 and we restart the "tty1" unit.
 $SIG{PIPE} = "IGNORE";
 
-sub getActiveUnits {
+# Asks the currently running systemd instance via dbus which units are active.
+# Returns a hash where the key is the name of each unit and the value a hash
+# of load, state, substate.
+sub get_active_units {
     my $mgr = Net::DBus->system->get_service("org.freedesktop.systemd1")->get_object("/org/freedesktop/systemd1");
     my $units = $mgr->ListUnitsByPatterns([], []);
     my $res = {};
@@ -119,7 +122,8 @@ sub getActiveUnits {
     return $res;
 }
 
-# Returns whether a systemd unit is active
+# Asks the currently running systemd instance whether a unit is currently active.
+# Takes the name of the unit as an argument and returns a bool whether the unit is active or not.
 sub unit_is_active {
     my ($unit_name) = @_;
 
@@ -132,7 +136,12 @@ sub unit_is_active {
     return $active_state eq "active" || $active_state eq "activating";
 }
 
-sub parseFstab {
+# Parse a fstab file, given its path.
+# Returns a tuple of filesystems and swaps.
+#
+# Filesystems is a hash of mountpoint and { device, fsType, options }
+# Swaps is a hash of device and { options }
+sub parse_fstab {
     my ($filename) = @_;
     my ($fss, $swaps);
     foreach my $line (read_file($filename, err_mode => "quiet")) {
@@ -160,7 +169,7 @@ sub parseFstab {
 #
 # Instead of returning the hash, this subroutine takes a hashref to return the data in. This
 # allows calling the subroutine multiple times with the same hash to parse override files.
-sub parseSystemdIni {
+sub parse_systemd_ini {
     my ($unitContents, $path) = @_;
     # Tie the ini file to a hash for easier access
     tie(my %fileContents, "Config::IniFiles", (-file => $path, -allowempty => 1, -allowcontinue => 1)); ## no critic(Miscellanea::ProhibitTies)
@@ -197,7 +206,7 @@ sub parseSystemdIni {
 
 # This subroutine takes the path to a systemd configuration file (like a unit configuration),
 # parses it, and returns a hash that contains the contents. The contents of this hash are
-# explained in the `parseSystemdIni` subroutine. Neither the sections nor the keys inside
+# explained in the `parse_systemd_ini` subroutine. Neither the sections nor the keys inside
 # the sections are consistently sorted.
 #
 # If a directory with the same basename ending in .d exists next to the unit file, it will be
@@ -211,14 +220,14 @@ sub parse_unit {
     # Valid characters in unit names are ASCII letters, digits, ":", "-", "_", ".", and "\"
     $unit_path =~ s/\\/\\\\/gmsx;
     foreach (glob("${unit_path}{,.d/*.conf}")) {
-        parseSystemdIni(\%unit_data, "$_")
+        parse_systemd_ini(\%unit_data, "$_")
     }
     return %unit_data;
 }
 
 # Checks whether a specified boolean in a systemd unit is true
 # or false, with a default that is applied when the value is not set.
-sub parseSystemdBool {
+sub parse_systemd_bool {
     my ($unitConfig, $sectionName, $boolName, $default) = @_;
 
     my @values = @{$unitConfig->{$sectionName}{$boolName} // []};
@@ -232,14 +241,16 @@ sub parseSystemdBool {
     return $last eq "1" || $last eq "yes" || $last eq "true" || $last eq "on";
 }
 
-sub recordUnit {
+# Writes a unit name into a given file to be more resilient against
+# crashes of the script. Does nothing when the action is dry-activate.
+sub record_unit {
     my ($fn, $unit) = @_;
     if ($action ne "dry-activate") {
         write_file($fn, { append => 1 }, "$unit\n");
     }
 }
 
-# The opposite of recordUnit, removes a unit name from a file
+# The opposite of record_unit, removes a unit name from a file
 sub unrecord_unit {
     my ($fn, $unit) = @_;
     if ($action ne "dry-activate") {
@@ -366,7 +377,9 @@ sub compare_units {
     return $ret;
 }
 
-sub handleModifiedUnit {
+# Called when a unit exists in both the old systemd and the new system and the units
+# differ. This figures out of what units are to be stopped, restarted, reloaded, started, and skipped.
+sub handle_modified_unit {
     my ($unit, $baseName, $newUnitFile, $newUnitInfo, $activePrev, $unitsToStop, $unitsToStart, $unitsToReload, $unitsToRestart, $unitsToSkip) = @_;
 
     if ($unit eq "sysinit.target" || $unit eq "basic.target" || $unit eq "multi-user.target" || $unit eq "graphical.target" || $unit =~ /\.path$/ || $unit =~ /\.slice$/) {
@@ -379,7 +392,7 @@ sub handleModifiedUnit {
         # Reload the changed mount unit to force a remount.
         # FIXME: only reload when Options= changed, restart otherwise
         $unitsToReload->{$unit} = 1;
-        recordUnit($reloadListFile, $unit);
+        record_unit($reloadListFile, $unit);
     } elsif ($unit =~ /\.socket$/) {
         # FIXME: do something?
         # Attempt to fix this: https://github.com/NixOS/nixpkgs/pull/141192
@@ -387,20 +400,20 @@ sub handleModifiedUnit {
         # More details: https://github.com/NixOS/nixpkgs/issues/74899#issuecomment-981142430
     } else {
         my %unitInfo = $newUnitInfo ? %{$newUnitInfo} : parse_unit($newUnitFile);
-        if (parseSystemdBool(\%unitInfo, "Service", "X-ReloadIfChanged", 0) and not $unitsToRestart->{$unit} and not $unitsToStop->{$unit}) {
+        if (parse_systemd_bool(\%unitInfo, "Service", "X-ReloadIfChanged", 0) and not $unitsToRestart->{$unit} and not $unitsToStop->{$unit}) {
             $unitsToReload->{$unit} = 1;
-            recordUnit($reloadListFile, $unit);
+            record_unit($reloadListFile, $unit);
         }
-        elsif (!parseSystemdBool(\%unitInfo, "Service", "X-RestartIfChanged", 1) || parseSystemdBool(\%unitInfo, "Unit", "RefuseManualStop", 0) || parseSystemdBool(\%unitInfo, "Unit", "X-OnlyManualStart", 0)) {
+        elsif (!parse_systemd_bool(\%unitInfo, "Service", "X-RestartIfChanged", 1) || parse_systemd_bool(\%unitInfo, "Unit", "RefuseManualStop", 0) || parse_systemd_bool(\%unitInfo, "Unit", "X-OnlyManualStart", 0)) {
             $unitsToSkip->{$unit} = 1;
         } else {
             # It doesn't make sense to stop and start non-services because
             # they can't have ExecStop=
-            if (!parseSystemdBool(\%unitInfo, "Service", "X-StopIfChanged", 1) || $unit !~ /\.service$/) {
+            if (!parse_systemd_bool(\%unitInfo, "Service", "X-StopIfChanged", 1) || $unit !~ /\.service$/) {
                 # This unit should be restarted instead of
                 # stopped and started.
                 $unitsToRestart->{$unit} = 1;
-                recordUnit($restartListFile, $unit);
+                record_unit($restartListFile, $unit);
                 # Remove from units to reload so we don't restart and reload
                 if ($unitsToReload->{$unit}) {
                     delete $unitsToReload->{$unit};
@@ -426,9 +439,9 @@ sub handleModifiedUnit {
                             if (-e "$out/etc/systemd/system/$socket") {
                                 $unitsToStart->{$socket} = 1;
                                 if ($unitsToStart eq $unitsToRestart) {
-                                    recordUnit($restartListFile, $socket);
+                                    record_unit($restartListFile, $socket);
                                 } else {
-                                    recordUnit($startListFile, $socket);
+                                    record_unit($startListFile, $socket);
                                 }
                                 $socket_activated = 1;
                             }
@@ -448,9 +461,9 @@ sub handleModifiedUnit {
                 if (!$socket_activated) {
                     $unitsToStart->{$unit} = 1;
                     if ($unitsToStart eq $unitsToRestart) {
-                        recordUnit($restartListFile, $unit);
+                        record_unit($restartListFile, $unit);
                     } else {
-                        recordUnit($startListFile, $unit);
+                        record_unit($startListFile, $unit);
                     }
                 }
 
@@ -479,7 +492,7 @@ my %unitsToFilter; # units not shown
 %unitsToReload = map { $_ => 1 }
     split("\n", read_file($reloadListFile, err_mode => "quiet") // "");
 
-my $activePrev = getActiveUnits();
+my $activePrev = get_active_units();
 while (my ($unit, $state) = each(%{$activePrev})) {
     my $baseUnit = $unit;
 
@@ -499,7 +512,7 @@ while (my ($unit, $state) = each(%{$activePrev})) {
     if (-e $prevUnitFile && ($state->{state} eq "active" || $state->{state} eq "activating")) {
         if (! -e $newUnitFile || abs_path($newUnitFile) eq "/dev/null") {
             my %unitInfo = parse_unit($prevUnitFile);
-            if (parseSystemdBool(\%unitInfo, "Unit", "X-StopOnRemoval", 1)) {
+            if (parse_systemd_bool(\%unitInfo, "Unit", "X-StopOnRemoval", 1)) {
                 $unitsToStop{$unit} = 1;
             }
         }
@@ -514,9 +527,9 @@ while (my ($unit, $state) = each(%{$activePrev})) {
             # active after the system has resumed, which probably
             # should not be the case.  Just ignore it.
             if ($unit ne "suspend.target" && $unit ne "hibernate.target" && $unit ne "hybrid-sleep.target") {
-                if (!(parseSystemdBool(\%unitInfo, "Unit", "RefuseManualStart", 0) || parseSystemdBool(\%unitInfo, "Unit", "X-OnlyManualStart", 0))) {
+                if (!(parse_systemd_bool(\%unitInfo, "Unit", "RefuseManualStart", 0) || parse_systemd_bool(\%unitInfo, "Unit", "X-OnlyManualStart", 0))) {
                     $unitsToStart{$unit} = 1;
-                    recordUnit($startListFile, $unit);
+                    record_unit($startListFile, $unit);
                     # Don't spam the user with target units that always get started.
                     $unitsToFilter{$unit} = 1;
                 }
@@ -533,7 +546,7 @@ while (my ($unit, $state) = each(%{$activePrev})) {
             # Stopping a target generally has no effect on other units
             # (unless there is a PartOf dependency), so this is just a
             # bookkeeping thing to get systemd to do the right thing.
-            if (parseSystemdBool(\%unitInfo, "Unit", "X-StopOnReconfiguration", 0)) {
+            if (parse_systemd_bool(\%unitInfo, "Unit", "X-StopOnReconfiguration", 0)) {
                 $unitsToStop{$unit} = 1;
             }
         }
@@ -543,16 +556,18 @@ while (my ($unit, $state) = each(%{$activePrev})) {
             my %new_unit_info = parse_unit($newUnitFile);
             my $diff = compare_units(\%old_unit_info, \%new_unit_info);
             if ($diff == 1) {
-                handleModifiedUnit($unit, $baseName, $newUnitFile, \%new_unit_info, $activePrev, \%unitsToStop, \%unitsToStart, \%unitsToReload, \%unitsToRestart, \%unitsToSkip);
+                handle_modified_unit($unit, $baseName, $newUnitFile, \%new_unit_info, $activePrev, \%unitsToStop, \%unitsToStart, \%unitsToReload, \%unitsToRestart, \%unitsToSkip);
             } elsif ($diff == 2 and not $unitsToRestart{$unit}) {
                 $unitsToReload{$unit} = 1;
-                recordUnit($reloadListFile, $unit);
+                record_unit($reloadListFile, $unit);
             }
         }
     }
 }
 
-sub pathToUnitName {
+# Converts a path to the name of a systemd mount unit that would be responsible
+# for mounting this path.
+sub path_to_unit_name {
     my ($path) = @_;
     # Use current version of systemctl binary before daemon is reexeced.
     open(my $cmd, "-|", "$curSystemd/systemd-escape", "--suffix=mount", "-p", $path)
@@ -568,12 +583,12 @@ sub pathToUnitName {
 # automatically by starting local-fs.target.  FIXME: might be nicer if
 # we generated units for all mounts; then we could unify this with the
 # unit checking code above.
-my ($prevFss, $prevSwaps) = parseFstab("/etc/fstab");
-my ($newFss, $newSwaps) = parseFstab("$out/etc/fstab");
+my ($prevFss, $prevSwaps) = parse_fstab("/etc/fstab");
+my ($newFss, $newSwaps) = parse_fstab("$out/etc/fstab");
 foreach my $mountPoint (keys(%$prevFss)) {
     my $prev = $prevFss->{$mountPoint};
     my $new = $newFss->{$mountPoint};
-    my $unit = pathToUnitName($mountPoint);
+    my $unit = path_to_unit_name($mountPoint);
     if (!defined($new)) {
         # Filesystem entry disappeared, so unmount it.
         $unitsToStop{$unit} = 1;
@@ -581,11 +596,11 @@ foreach my $mountPoint (keys(%$prevFss)) {
         # Filesystem type or device changed, so unmount and mount it.
         $unitsToStop{$unit} = 1;
         $unitsToStart{$unit} = 1;
-        recordUnit($startListFile, $unit);
+        record_unit($startListFile, $unit);
     } elsif ($prev->{options} ne $new->{options}) {
         # Mount options changes, so remount it.
         $unitsToReload{$unit} = 1;
-        recordUnit($reloadListFile, $unit);
+        record_unit($reloadListFile, $unit);
     }
 }
 
@@ -620,8 +635,9 @@ if ($prevSystemdSystemConfig ne $newSystemdSystemConfig) {
     $restartSystemd = 1;
 }
 
-
-sub filterUnits {
+# Takes an array of unit names and returns an array with the same elements,
+# except all units that are also in the global variable `unitsToFilter`.
+sub filter_units {
     my ($units) = @_;
     my @res;
     foreach my $unit (sort(keys(%{$units}))) {
@@ -632,7 +648,7 @@ sub filterUnits {
     return @res;
 }
 
-my @unitsToStopFiltered = filterUnits(\%unitsToStop);
+my @unitsToStopFiltered = filter_units(\%unitsToStop);
 
 
 # Show dry-run actions.
@@ -668,7 +684,7 @@ if ($action eq "dry-activate") {
             next;
         }
 
-        handleModifiedUnit($unit, $baseName, $newUnitFile, undef, $activePrev, \%unitsToRestart, \%unitsToRestart, \%unitsToReload, \%unitsToRestart, \%unitsToSkip);
+        handle_modified_unit($unit, $baseName, $newUnitFile, undef, $activePrev, \%unitsToRestart, \%unitsToRestart, \%unitsToReload, \%unitsToRestart, \%unitsToSkip);
     }
     unlink($dryRestartByActivationFile);
 
@@ -677,7 +693,7 @@ if ($action eq "dry-activate") {
 
         if (defined($activePrev->{$unit}) and not $unitsToRestart{$unit} and not $unitsToStop{$unit}) {
             $unitsToReload{$unit} = 1;
-            recordUnit($reloadListFile, $unit);
+            record_unit($reloadListFile, $unit);
         }
     }
     unlink($dryReloadByActivationFile);
@@ -691,7 +707,7 @@ if ($action eq "dry-activate") {
     if (scalar(keys(%unitsToRestart)) > 0) {
         print STDERR "would restart the following units: ", join(", ", sort(keys(%unitsToRestart))), "\n";
     }
-    my @unitsToStartFiltered = filterUnits(\%unitsToStart);
+    my @unitsToStartFiltered = filter_units(\%unitsToStart);
     if (scalar(@unitsToStartFiltered)) {
         print STDERR "would start the following units: ", join(", ", @unitsToStartFiltered), "\n";
     }
@@ -737,11 +753,11 @@ foreach (split("\n", read_file($restartByActivationFile, err_mode => "quiet") //
     # Start units if they were not active previously
     if (not defined($activePrev->{$unit})) {
         $unitsToStart{$unit} = 1;
-        recordUnit($startListFile, $unit);
+        record_unit($startListFile, $unit);
         next;
     }
 
-    handleModifiedUnit($unit, $baseName, $newUnitFile, undef, $activePrev, \%unitsToRestart, \%unitsToRestart, \%unitsToReload, \%unitsToRestart, \%unitsToSkip);
+    handle_modified_unit($unit, $baseName, $newUnitFile, undef, $activePrev, \%unitsToRestart, \%unitsToRestart, \%unitsToReload, \%unitsToRestart, \%unitsToSkip);
 }
 # We can remove the file now because it has been propagated to the other restart/reload files
 unlink($restartByActivationFile);
@@ -751,7 +767,7 @@ foreach (split("\n", read_file($reloadByActivationFile, err_mode => "quiet") //
 
     if (defined($activePrev->{$unit}) and not $unitsToRestart{$unit} and not $unitsToStop{$unit}) {
         $unitsToReload{$unit} = 1;
-        recordUnit($reloadListFile, $unit);
+        record_unit($reloadListFile, $unit);
     }
 }
 # We can remove the file now because it has been propagated to the other reload file
@@ -800,9 +816,9 @@ if (scalar(keys(%unitsToReload)) > 0) {
         if (!unit_is_active($unit)) {
             # Figure out if we need to start the unit
             my %unit_info = parse_unit("$out/etc/systemd/system/$unit");
-            if (!(parseSystemdBool(\%unit_info, "Unit", "RefuseManualStart", 0) || parseSystemdBool(\%unit_info, "Unit", "X-OnlyManualStart", 0))) {
+            if (!(parse_systemd_bool(\%unit_info, "Unit", "RefuseManualStart", 0) || parse_systemd_bool(\%unit_info, "Unit", "X-OnlyManualStart", 0))) {
                 $unitsToStart{$unit} = 1;
-                recordUnit($startListFile, $unit);
+                record_unit($startListFile, $unit);
             }
             # Don't reload the unit, reloading would fail
             delete %unitsToReload{$unit};
@@ -832,7 +848,7 @@ if (scalar(keys(%unitsToRestart)) > 0) {
 # that are symlinks to other units.  We shouldn't start both at the
 # same time because we'll get a "Failed to add path to set" error from
 # systemd.
-my @unitsToStartFiltered = filterUnits(\%unitsToStart);
+my @unitsToStartFiltered = filter_units(\%unitsToStart);
 if (scalar(@unitsToStartFiltered)) {
     print STDERR "starting the following units: ", join(", ", @unitsToStartFiltered), "\n"
 }
@@ -842,7 +858,7 @@ unlink($startListFile);
 
 # Print failed and new units.
 my (@failed, @new);
-my $activeNew = getActiveUnits();
+my $activeNew = get_active_units();
 while (my ($unit, $state) = each(%{$activeNew})) {
     if ($state->{state} eq "failed") {
         push(@failed, $unit);
