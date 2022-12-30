From: "Mitchell Tishmack" <git@mitchty.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/pacemaker: updates to allow ocf:heartbeat:IPaddr2 resources
Date: Fri, 30 Dec 2022 00:23:45 +0000
Message-ID: <208298.patch.93d78bbec9de@nixpkgs.nixlore.dev>
In-Reply-To: <208298@nixpkgs.nixlore.dev>
References: <208298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208298/commits/93d78bbec9dec12994dd9b84ae9a2af0d2a065ee
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added/refactored pacemaker tests to test for vip IPaddr2 resource usage. Future
work might be to wrap the config into nixos module options for corosync.

Other ocfs:heartbeat:* resources might need similar work and/or tests added. For
now I only validated IPaddr2 as thats what I need.

I also punted on linking the vip to the cat test resource for now and simply
ping the vip address in the test to see if it is moving or not.
---
 .../services/cluster/pacemaker/default.nix    |   3 +-
 nixos/tests/pacemaker.nix                     | 111 ++++++++++--------
 .../linux/ocf-resource-agents/default.nix     |  18 +++
 .../improve-command-detection.patch           |  24 ++++
 4 files changed, 107 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/os-specific/linux/ocf-resource-agents/improve-command-detection.patch

diff --git a/nixos/modules/services/cluster/pacemaker/default.nix b/nixos/modules/services/cluster/pacemaker/default.nix
index c2edc04f70b5..a9d1706bbe46 100644
--- a/nixos/modules/services/cluster/pacemaker/default.nix
+++ b/nixos/modules/services/cluster/pacemaker/default.nix
@@ -26,7 +26,7 @@ in
       '';
     } ];
 
-    environment.systemPackages = [ cfg.package ];
+    environment.systemPackages = [ cfg.package pkgs.ocf-resource-agents pkgs.iproute2 ];
 
     # required by pacemaker
     users.users.hacluster = {
@@ -43,6 +43,7 @@ in
     systemd.packages = [ cfg.package ];
     systemd.services.pacemaker = {
       wantedBy = [ "multi-user.target" ];
+      path = [ pkgs.coreutils pkgs.iproute2 pkgs.ocf-resource-agents ];
       serviceConfig = {
         ExecStartPost = "${pkgs.coreutils}/bin/chown -R hacluster:pacemaker /var/lib/pacemaker";
         StateDirectory = "pacemaker";
diff --git a/nixos/tests/pacemaker.nix b/nixos/tests/pacemaker.nix
index b1984e80fb76..e27c092e84eb 100644
--- a/nixos/tests/pacemaker.nix
+++ b/nixos/tests/pacemaker.nix
@@ -48,6 +48,8 @@ import ./make-test-python.nix  ({ pkgs, lib, ... }: rec {
   # node and waits for service restart on another node
   testScript =
     let
+      vip = "192.168.0.100";
+
       resources = builtins.toFile "cib-resources.xml" ''
         <resources>
           <primitive id="cat" class="systemd" type="ha-cat">
@@ -57,8 +59,21 @@ import ./make-test-python.nix  ({ pkgs, lib, ... }: rec {
               <op id="monitor-cat" name="monitor" interval="1s" timeout="1s"/>
             </operations>
           </primitive>
+          <primitive class="ocf" id="vip" provider="heartbeat" type="IPaddr2">
+            <instance_attributes id="vip-instance_attributes">
+              <nvpair id="vip-instance_attributes-cidr_netmask" name="cidr_netmask" value="24"/>
+              <nvpair id="vip-instance_attributes-ip" name="ip" value="${vip}"/>
+              <nvpair id="vip-instance_attributes-nic" name="nic" value="eth1"/>
+            </instance_attributes>
+            <operations>
+              <op id="vip-monitor-interval-30s" interval="30s" name="monitor"/>
+              <op id="vip-start-interval-0s" interval="0s" name="start" timeout="20s"/>
+              <op id="vip-stop-interval-0s" interval="0s" name="stop" timeout="20s"/>
+            </operations>
+          </primitive>
         </resources>
       '';
+      pacemaker = "pacemaker.service";
     in ''
       import re
       import time
@@ -67,59 +82,59 @@ import ./make-test-python.nix  ({ pkgs, lib, ... }: rec {
 
       ${lib.concatMapStrings (node: ''
         ${node}.wait_until_succeeds("corosync-quorumtool")
-        ${node}.wait_for_unit("pacemaker.service")
+        ${node}.wait_for_unit("${pacemaker}")
       '') (builtins.attrNames nodes)}
 
+      def running_node():
+        for machine in machines:
+          if machine.booted:
+            return machine
+
+      def find_node_for_service(service_name):
+        node = running_node()
+        while True:
+          output = node.succeed("crm_resource --resource {} --locate".format(service_name))
+          match = re.search("is running on: (.+)", output)
+          if match:
+            for machine in machines:
+              if machine.name == match.group(1):
+                return machine
+          time.sleep(1)
+
+      def ping_vip():
+        node = running_node()
+        node.succeed("ping -v -4 -c 10 -i 1 ${vip}")
+
       # No STONITH device
       node1.succeed("crm_attribute -t crm_config -n stonith-enabled -v false")
-      # Configure the cat resource
+
+      # Configure the test resources
       node1.succeed("cibadmin --replace --scope resources --xml-file ${resources}")
 
-      # wait until the service is started
-      while True:
-        output = node1.succeed("crm_resource -r cat --locate")
-        match = re.search("is running on: (.+)", output)
-        if match:
-          for machine in machines:
-            if machine.name == match.group(1):
-              current_node = machine
-          break
-        time.sleep(1)
-
-      current_node.succeed("systemctl restart pacemaker")
-      time.sleep(10)
-
-      # wait until the service is started
-      while True:
-        output = node1.succeed("crm_resource -r cat --locate")
-        match = re.search("is running on: (.+)", output)
-        if match:
-          for machine in machines:
-            if machine.name == match.group(1):
-              current_node = machine
-          break
-        time.sleep(1)
-
-      current_node.log("Service running here after systemctl restart")
-      current_node.crash()
-
-      # pick another node that's still up
-      for machine in machines:
-        if machine.booted:
-          check_node = machine
-
-      # find where the service has been started next
-      while True:
-        output = check_node.succeed("crm_resource -r cat --locate")
-        match = re.search("is running on: (.+)", output)
-        # output will remain the old current_node until the crash is detected by pacemaker
-        if match and match.group(1) != current_node.name:
-          for machine in machines:
-            if machine.name == match.group(1):
-              next_node = machine
-          break
-        time.sleep(1)
-
-      next_node.log("Service migrated here after crash")
+      # Validate that restarting the pacemaker systemd unit and then crashing
+      # the node itself still results in a working cluster eventually.
+      for service in ["cat", "vip"]:
+        # Make sure all 3 nodes are up before each resource test is ran from prior crashes
+        start_all()
+
+        current_node = find_node_for_service(service)
+
+        current_node.succeed("systemctl restart pacemaker")
+        current_node.wait_for_unit("${pacemaker}")
+        time.sleep(3) # pacemaker twiddles thumbs after restart, give it some time
+        current_node = find_node_for_service(service)
+        current_node.log("Service {} running here after systemctl restart".format(service))
+
+        if service == "vip":
+          ping_vip()
+
+        current_node.crash()
+        time.sleep(10)
+        current_node = find_node_for_service(service)
+        current_node.log("Service {} running here after crash".format(service))
+        current_node.wait_for_unit("${pacemaker}")
+
+        if service == "vip":
+          ping_vip()
   '';
 })
diff --git a/pkgs/os-specific/linux/ocf-resource-agents/default.nix b/pkgs/os-specific/linux/ocf-resource-agents/default.nix
index 8d7f2b527144..aa1bd742b60c 100644
--- a/pkgs/os-specific/linux/ocf-resource-agents/default.nix
+++ b/pkgs/os-specific/linux/ocf-resource-agents/default.nix
@@ -10,6 +10,9 @@
 , python3
 , glib
 , drbd
+, iproute2
+, gawk
+, coreutils
 , pacemaker
 }:
 
@@ -32,6 +35,8 @@ let
       sha256 = "0haryi3yrszdfpqnkfnppxj1yiy6ipah6m80snvayc7v0ss0wnir";
     };
 
+    patches = [ ./improve-command-detection.patch ];
+
     nativeBuildInputs = [
       autoreconfHook
       pkg-config
@@ -42,6 +47,19 @@ let
       python3
     ];
 
+    # Note using wrapProgram had issues with the findif.sh script So insert an
+    # updated PATH after the shebang with what it needs to run instead.
+    #
+    # substituteInPlace also had issues.
+    #
+    # edits to ocf-binaries are a minimum to get ocf:heartbeat:IPaddr2 to function
+    postInstall = ''
+      sed -i '1 iPATH=$PATH:${iproute2}/bin:${gawk}/bin:${coreutils}/bin' $out/lib/ocf/lib/heartbeat/findif.sh
+      patchShebangs $out/lib/ocf/lib/heartbeat
+      sed -i -e "s|AWK:=.*|AWK:=${gawk}/bin/awk}|" $out/lib/ocf/lib/heartbeat/ocf-binaries
+      sed -i -e "s|IP2UTIL:=ip|IP2UTIL:=${iproute2}/bin/ip}|" $out/lib/ocf/lib/heartbeat/ocf-binaries
+    '';
+
     meta = with lib; {
       homepage = "https://github.com/ClusterLabs/resource-agents";
       description = "Combined repository of OCF agents from the RHCS and Linux-HA projects";
diff --git a/pkgs/os-specific/linux/ocf-resource-agents/improve-command-detection.patch b/pkgs/os-specific/linux/ocf-resource-agents/improve-command-detection.patch
new file mode 100644
index 000000000000..8dbe0f5a2e96
--- /dev/null
+++ b/pkgs/os-specific/linux/ocf-resource-agents/improve-command-detection.patch
@@ -0,0 +1,24 @@
+diff --git a/heartbeat/ocf-binaries.in b/heartbeat/ocf-binaries.in
+index e9bf95fc..3392bb0b 100644
+--- a/heartbeat/ocf-binaries.in
++++ b/heartbeat/ocf-binaries.in
+@@ -59,17 +59,12 @@ check_binary () {
+ 	    # Chances are we have a fully setup OCF environment
+ 	    ocf_exit_reason "Setup problem: couldn't find command: $1"
+ 	else 
+-	    echo "Setup problem: couldn't find command: $1"
++	    echo "Setup problem2: couldn't find command: $1"
+ 	fi
+ 	exit $OCF_ERR_INSTALLED
+     fi
+ }
+ 
+ have_binary () {
+-    if [ "$OCF_TESTER_FAIL_HAVE_BINARY" = "1" ]; then
+-    	false
+-    else
+-	local bin=`echo $1 | sed -e 's/ -.*//'`
+-	test -x "`which $bin 2>/dev/null`"
+-    fi
++   command -v $(echo $1 | sed -e 's/ -.*//')
+ }
