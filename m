From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/79] nixos/switch-to-configuration: query active nspawn instance names via DBus
Date: Tue, 05 Oct 2021 19:47:30 +0000
Message-ID: <140669.patch.d39b85fe5fcf@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/d39b85fe5fcfdb6ea7d4976e46e3849e796a79cc
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original implementation is pretty hacky and doesn't work correctly
if the name of one running instance is the prefix of the name another
instance (e.g. `foo` and `foobar`).

Using `ListMachines` from machined's DBus API instead to get some
structure data seems more reasonable here. This is also the way how
`machienctl list` retrieves running machines.
---
 .../activation/switch-to-configuration.pl     | 36 ++++++++++---------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index 698b2caaa039..9e02668630cc 100755
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -125,14 +125,11 @@ EOF
 # virtual console 1 and we restart the "tty1" unit.
 $SIG{PIPE} = "IGNORE";
 
-# Replacement for Net::DBus that calls busctl of the current systemd, parses
-# it's json output and returns the response using only core modules to reduce
-# dependencies on perlPackages in baseSystem
-sub busctl_call_systemd1_mgr {
-    my (@args) = @_;
+sub call_systemd_dbus_api {
+    my ($api_name, @args) = @_;
     my $cmd = [
-        "$cur_systemd/busctl", "--json=short", "call", "org.freedesktop.systemd1",
-        "/org/freedesktop/systemd1", "org.freedesktop.systemd1.Manager",
+        "$cur_systemd/busctl", "--json=short", "call", "org.freedesktop.${api_name}",
+        "/org/freedesktop/${api_name}", "org.freedesktop.${api_name}.Manager",
         @args
     ];
 
@@ -143,6 +140,15 @@ sub busctl_call_systemd1_mgr {
     return $res;
 }
 
+sub busctl_call_systemd1_mgr {
+    my (@args) = @_;
+    return call_systemd_dbus_api("systemd1", @args);
+}
+
+# Replacement for Net::DBus that calls busctl of the current systemd, parses
+# it's json output and returns the response using only core modules to reduce
+# dependencies on perlPackages in baseSystem
+
 # Asks the currently running systemd instance via dbus which units are active.
 # Returns a hash where the key is the name of each unit and the value a hash
 # of load, state, substate.
@@ -487,17 +493,12 @@ sub compare_nspawn_units {
     return 0;
 }
 
-
-my $active_containers = `machinectl list`;
-sub is_container_running {
-    my ($name) = @_;
-    if (index($active_containers, $name) != -1) {
-        return 1;
-    }
-    return 0;
+sub list_running_nspawn_machines {
+    my $raw = call_systemd_dbus_api("machine1", qw/ListMachines/)->{data}->[0];
+    my %running_machines = map { $_->[0] => 1 } grep { $_->[0] ne ".host" } @{$raw};
+    return %running_machines;
 }
 
-
 # Called when a unit exists in both the old systemd and the new system and the units
 # differ. This figures out of what units are to be stopped, restarted, reloaded, started, and skipped.
 sub handle_modified_unit { ## no critic(Subroutines::ProhibitManyArgs, Subroutines::ProhibitExcessComplexity)
@@ -623,6 +624,7 @@ my %units_to_filter; # units not shown
 my @current_nspawn_units = glob("/etc/systemd/nspawn/*.nspawn");
 my @new_nspawn_units = glob("$out/etc/systemd/nspawn/*.nspawn");
 my %current_units_cmp = map { $_ => 1 } @current_nspawn_units;
+my %running_containers = list_running_nspawn_machines();
 foreach my $new_unit_file (@new_nspawn_units) {
     my $container_name = basename($new_unit_file);
     $container_name =~ s/\.nspawn//;
@@ -651,7 +653,7 @@ foreach my $new_unit_file (@new_nspawn_units) {
 |Reload  |1      |Y     |-      |
 =cut
         if ($strategy ne "restart" and ($changed == 0 or $strategy eq "reload")) {
-            if (is_container_running($container_name) == 1) {
+            if (exists($running_containers{$container_name})) {
                 $units_to_reload{$unit_name} = 1;
             }
         } elsif ($changed == 1) {
