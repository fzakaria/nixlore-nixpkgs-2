From: "Lucas Savva" <lucas@m1cr0man.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/79] nixos/systemd-nspawn: Updates to switch-to-configuration.pl
Date: Tue, 05 Oct 2021 19:47:29 +0000
Message-ID: <140669.patch.c050ae40cc34@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/c050ae40cc347d94ffee0f435a87628bafca3702
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a refactor of the necessary changes for RFC108 to
reduce the delta with current master and conform it to code
changes made to switch-to-configuration.pl since the project
started. I'll try to summarise the changes:

- Camel case to snake case
- Try to conform compare_nspawn_units to match the style and
 logic of compare_units for long term maintainability.
- Remove fingerprintNspawnUnits and use comp_array over deepCmp.
 By using parse_unit instead of parseNspawn, override confs will
 be factored in to the data loading and comparison so I don't see
 a need to do the fingerprinting.
- Remove use of smartmatch in favour of hash map membership,
 see L331/%section_cmp as an example of this being done elsewhere.
- @systemd@ -> $new_systemd

Overall, I hope this makes the RFC108 component changes to the
script easier to maintain in nixpkgs.

Imported from https://github.com/Ma27/nixpkgs/pull/6

Co-authored-by: Maximilian Bosch <maximilian@mbosch.me>
---
 .../activation/switch-to-configuration.pl     | 277 ++++++++++--------
 1 file changed, 153 insertions(+), 124 deletions(-)

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index 475bf263eb06..698b2caaa039 100755
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -21,7 +21,6 @@ use File::Slurp qw(read_file write_file edit_file);
 use JSON::PP;
 use IPC::Cmd;
 use Sys::Syslog qw(:standard :macros);
-use experimental 'smartmatch';
 use Cwd qw(abs_path);
 
 ## no critic(ControlStructures::ProhibitDeepNests)
@@ -244,29 +243,6 @@ sub parse_systemd_ini {
     return;
 }
 
-sub parseNspawn {
-    my ($filename) = @_;
-    my $info = {};
-    parseKeyValuesArray($info, read_file($filename));
-    return $info;
-}
-
-sub parseKeyValuesArray {
-    my $info = shift;
-    foreach my $line (@_) {
-        $line =~ /^([^=]+)=(.*)$/ or next;
-        unless (exists $info->{$1}) {
-            $info->{$1} = ();
-        }
-        push @{$info->{$1}}, $2;
-    }
-}
-
-sub boolIsTrue {
-    my ($s) = @_;
-    return $s eq "yes" || $s eq "true";
-}
-
 # This subroutine takes the path to a systemd configuration file (like a unit configuration),
 # parses it, and returns a hash that contains the contents. The contents of this hash are
 # explained in the `parse_systemd_ini` subroutine. Neither the sections nor the keys inside
@@ -325,6 +301,11 @@ sub unrecord_unit {
     return;
 }
 
+sub comp_array {
+    my ($a, $b) = @_;
+    return join("\0", @{$a}) eq join("\0", @{$b});
+};
+
 # Compare the contents of two unit files and return whether the unit
 # needs to be restarted or reloaded. If the units differ, the service
 # is restarted unless the only difference is `X-Reload-Triggers` in the
@@ -348,11 +329,6 @@ sub compare_units { ## no critic(Subroutines::ProhibitExcessComplexity)
         SourcePath
     );
 
-    my $comp_array = sub {
-      my ($a, $b) = @_;
-      return join("\0", @{$a}) eq join("\0", @{$b});
-    };
-
     # Comparison hash for the sections
     my %section_cmp = map { $_ => 1 } keys(%{$new_unit});
     # Iterate over the sections
@@ -396,7 +372,7 @@ sub compare_units { ## no critic(Subroutines::ProhibitExcessComplexity)
             }
             my @new_value = @{$new_unit->{$section_name}{$ini_key}};
             # If the contents are different, the units are different
-            if (not $comp_array->(\@cur_value, \@new_value)) {
+            if (not comp_array(\@cur_value, \@new_value)) {
                 # Check if only the reload triggers changed or one of the ignored keys
                 if ($section_name eq "Unit") {
                     if ($ini_key eq "X-Reload-Triggers") {
@@ -444,6 +420,84 @@ sub compare_units { ## no critic(Subroutines::ProhibitExcessComplexity)
     return $ret;
 }
 
+
+sub compare_nspawn_units {
+    # Intentionally trying to keep this similar to compare_units.
+    my ($cur_unit, $new_unit) = @_;
+
+    # Keys to ignore
+    my %ignored_keys = map { $_ => 1 } qw(
+        Parameters
+        X-ActivationStrategy
+    );
+
+    # Comparison hash for the sections
+    my %section_cmp = map { $_ => 1 } keys(%{$new_unit});
+
+    # Iterate over the sections
+    foreach my $section_name (keys(%{$cur_unit})) {
+        # Missing section in the new unit.
+        if (not exists($section_cmp{$section_name})) {
+            return 1;
+        }
+
+        # Delete the key from the hashmap. Used later to determine
+        # if some sections exist in new unit but not in current unit.
+        delete $section_cmp{$section_name};
+
+        # Comparison hash for the section contents
+        my %ini_cmp = map { $_ => 1 } keys(%{$new_unit->{$section_name}});
+
+        # Iterate over the keys of the section
+        foreach my $ini_key (keys(%{$cur_unit->{$section_name}})) {
+            # Check that the key exists in the new unit, matches in value or is ignored.
+            if (
+                exists($ini_cmp{$ini_key}) and (
+                    defined($ignored_keys{$ini_key})
+                    or comp_array(
+                        \@{$cur_unit->{$section_name}{$ini_key}},
+                        \@{$new_unit->{$section_name}{$ini_key}}
+                    )
+                )
+            ) {
+                # Delete the key from the hashmap. Used later to determine
+                # if some keys exist in new unit but not in current unit,
+                # or they differ.
+                delete $ini_cmp{$ini_key};
+
+            } else {
+                # Key is missing or differs to the new unit.
+                return 1;
+            }
+        }
+
+        # Missing key(s) in the current unit.
+        # If they are not ignorable, a restart is required.
+        foreach my $ini_key (keys(%ini_cmp)) {
+            if (not defined($ignored_keys{$ini_key})) {
+                return 1;
+            }
+        }
+    }
+
+    # Missing section(s) in the current unit.
+    if (%section_cmp) {
+        return 1;
+    }
+    return 0;
+}
+
+
+my $active_containers = `machinectl list`;
+sub is_container_running {
+    my ($name) = @_;
+    if (index($active_containers, $name) != -1) {
+        return 1;
+    }
+    return 0;
+}
+
+
 # Called when a unit exists in both the old systemd and the new system and the units
 # differ. This figures out of what units are to be stopped, restarted, reloaded, started, and skipped.
 sub handle_modified_unit { ## no critic(Subroutines::ProhibitManyArgs, Subroutines::ProhibitExcessComplexity)
@@ -521,28 +575,29 @@ sub handle_modified_unit { ## no critic(Subroutines::ProhibitManyArgs, Subroutin
                     }
                 }
 
+                # Skip the following logic for systemd-nspawn units
+                if (index($unit, "systemd-nspawn@") ne -1) {
+                    return;
+                }
+
                 # If the unit is not socket-activated, record
                 # that this unit needs to be started below.
                 # We write this to a file to ensure that the
                 # service gets restarted if we're interrupted.
                 if (!$socket_activated) {
-                    if (index($unit, "systemd-nspawn@") == -1) {
-                        $units_to_start->{$unit} = 1;
-                        if ($units_to_start eq $units_to_restart) {
-                            record_unit($restart_list_file, $unit);
-                        } else {
-                            record_unit($start_list_file, $unit);
-                        }
+                    $units_to_start->{$unit} = 1;
+                    if ($units_to_start eq $units_to_restart) {
+                        record_unit($restart_list_file, $unit);
+                    } else {
+                        record_unit($start_list_file, $unit);
                     }
                 }
 
-                if (index($unit, "systemd-nspawn@") == -1) {
-                    $units_to_stop->{$unit} = 1;
-                    # Remove from units to reload so we don't restart and reload
-                    if ($units_to_reload->{$unit}) {
-                        delete $units_to_reload->{$unit};
-                        unrecord_unit($reload_list_file, $unit);
-                    }
+                $units_to_stop->{$unit} = 1;
+                # Remove from units to reload so we don't restart and reload
+                if ($units_to_reload->{$unit}) {
+                    delete $units_to_reload->{$unit};
+                    unrecord_unit($reload_list_file, $unit);
                 }
             }
         }
@@ -564,86 +619,58 @@ my %units_to_filter; # units not shown
 %units_to_reload = map { $_ => 1 }
     split(/\n/msx, read_file($reload_list_file, err_mode => "quiet") // "");
 
-sub deepCmp {
-    my ($a, $b) = @_;
-    if (@$a != @$b) {
-        return 1;
-    }
-    foreach (my $i = 0; $i < @$a; $i++) {
-        if (@$a[$i] ne @$b[$i]) {
-            return 1;
-        }
-    }
-    return 0;
-}
-
-sub compareNspawnUnits {
-    my ($old, $new) = @_;
-    my $contentsOld = parseNspawn($old);
-    my $contentsNew = parseNspawn($new);
-
-    foreach (keys %$contentsOld) {
-        my $oldKey = $_;
-        foreach (keys %$contentsNew) {
-            my $newKey = $_;
-            next if $newKey ne $oldKey
-                or $newKey eq 'Parameters'
-                or $newKey eq 'X-ActivationStrategy';
-
-            if (deepCmp($contentsOld->{$oldKey}, $contentsNew->{$newKey}) != 0) {
-                return (1, $contentsNew->{'X-ActivationStrategy'}[0] // "dynamic");
-            }
-        }
-    }
-
-    return (0, $contentsNew->{'X-ActivationStrategy'}[0] // "dynamic");
-}
-
-my $activeContainersOut = `machinectl list`;
-sub isContainerRunning {
-    my ($name) = @_;
-    if (index($activeContainersOut, $name) != -1) {
-        return 1;
-    }
-    return 0;
-}
-
-my @currentNspawnUnits = glob("/etc/systemd/nspawn/*.nspawn");
-my @upcomingNspawnUnits = glob("$out/etc/systemd/nspawn/*.nspawn");
-sub fingerprintUnit {
-    my ($s) = @_;
-    return abs_path($s) . (-f "${s}.d/overrides.conf" ? " " . abs_path "${s}.d/overrides.conf" : "");
-}
-foreach (@upcomingNspawnUnits) {
-    my $unit = basename($_);
-    $unit =~ s/\.nspawn//;
-    my $unitName = "systemd-nspawn\@$unit.service";
-    my $orig = $_;
-    $orig =~ s/^$out//;
-    if ($orig ~~ @currentNspawnUnits) {
-        if (fingerprintUnit($_) ne fingerprintUnit($orig)) {
-            my ($eq, $strategy) = compareNspawnUnits($orig, $_);
-            if ($strategy ne "none") {
-                if ($strategy ne "restart" and ($eq == 0 or $strategy eq "reload")) {
-                    if (isContainerRunning($unit) == 1) {
-                        $units_to_reload{$unitName} = 1;
-                    }
-                } elsif ($eq == 1) {
-                    $units_to_restart{$unitName} = 1;
-                }
+# Handle nspawn unit changes
+my @current_nspawn_units = glob("/etc/systemd/nspawn/*.nspawn");
+my @new_nspawn_units = glob("$out/etc/systemd/nspawn/*.nspawn");
+my %current_units_cmp = map { $_ => 1 } @current_nspawn_units;
+foreach my $new_unit_file (@new_nspawn_units) {
+    my $container_name = basename($new_unit_file);
+    $container_name =~ s/\.nspawn//;
+    my $unit_name = "systemd-nspawn\@$container_name.service";
+
+    my $cur_unit_file = $new_unit_file;
+    $cur_unit_file =~ s/^$out//;
+    if (exists($current_units_cmp{$cur_unit_file})) {
+        my %new_unit_info = parse_unit($new_unit_file);
+        my $strategy = $new_unit_info{"Exec"}{"X-ActivationStrategy"}[0] // "dynamic";
+
+        # Skip comparison logic/restart check if ActivationStrategy is "none"
+        next if $strategy eq "none";
+
+        my %cur_unit_info = parse_unit($cur_unit_file);
+        my $changed = compare_nspawn_units(\%cur_unit_info, \%new_unit_info);
+
+=pod Truth table for restarts
+|Strategy|Changed|Reload|Restart|
+|--------|-------|------|-------|
+|Dynamic |0      |Y     |-      |
+|Dynamic |1      |-     |Y      |
+|Restart |0      |-     |-      |
+|Restart |1      |-     |Y      |
+|Reload  |0      |Y     |-      |
+|Reload  |1      |Y     |-      |
+=cut
+        if ($strategy ne "restart" and ($changed == 0 or $strategy eq "reload")) {
+            if (is_container_running($container_name) == 1) {
+                $units_to_reload{$unit_name} = 1;
             }
+        } elsif ($changed == 1) {
+            $units_to_restart{$unit_name} = 1;
         }
     } else {
-        $units_to_start{$unitName} = 1;
+        # Start the unit if it didn't exist before
+        $units_to_start{$unit_name} = 1;
     }
 }
 
-foreach (@currentNspawnUnits) {
-    unless (-f "$out$_") {
-        my $unit = basename($_);
-        $unit =~ s/\.nspawn//;
-        my $unitName = "systemd-nspawn\@$unit.service";
-        $units_to_stop{$unitName} = 1;
+# Stop all now removed nspawn containers
+foreach my $cur_unit_file (@current_nspawn_units) {
+    my %cur_unit_info = parse_unit($cur_unit_file);
+    unless (-f "$out$cur_unit_file" || ($cur_unit_info{"Exec"}{'X-Imperative'}[0] // "0") == "1") {
+        my $container_name = basename($cur_unit_file);
+        $container_name =~ s/\.nspawn//;
+        my $unit_name = "systemd-nspawn\@$container_name.service";
+        $units_to_stop{$unit_name} = 1;
     }
 }
 
@@ -986,8 +1013,11 @@ if (scalar(keys(%units_to_reload)) > 0) {
 # Reload units that need it. This includes remounting changed mount
 # units.
 if (scalar(keys(%units_to_reload)) > 0) {
-    print STDERR "reloading the following units: ", join(", ", sort(keys(%units_to_reload))), "\n";
-    my @to_reload = sort(keys %units_to_reload);
+    my @to_reload = sort(keys(%units_to_reload));
+    print STDERR "reloading the following units: ", join(", ", @to_reload), "\n";
+
+    # Reloading containers & dbus.service in the same transaction causes
+    # the system to stall for about 1 minute.
     my (@services, @containers);
     foreach my $s (@to_reload) {
         if (index($s, "systemd-nspawn@") == 0) {
@@ -997,14 +1027,13 @@ if (scalar(keys(%units_to_reload)) > 0) {
         }
     }
 
-    # Reloading containers & dbus.service in the same transaction causes
-    # the system to stall for about 1 minute.
     if (scalar(@services) > 0) {
-        system("@systemd@/bin/systemctl", "reload", "--", @services) == 0 or $res = 4;
+        system("$new_systemd/bin/systemctl", "reload", "--", @services) == 0 or $res = 4;
     }
     if (scalar(@containers) > 0) {
-        system("@systemd@/bin/systemctl", "reload", "--", @containers) == 0 or $res = 4;
+        system("$new_systemd/bin/systemctl", "reload", "--", @containers) == 0 or $res = 4;
     }
+
     unlink($reload_list_file);
 }
 
