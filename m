From: "Mitchell Tishmack" <git@mitchty.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pacemaker: fix pacemaker not restarting properly
Date: Fri, 30 Dec 2022 00:23:44 +0000
Message-ID: <208298.patch.69691d4a6a67@nixpkgs.nixlore.dev>
In-Reply-To: <208298@nixpkgs.nixlore.dev>
References: <208298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208298/commits/69691d4a6a67f8c40c66440171d76817d9579cf4
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix might be a bit blunt but without it it cannot write/update to the
/var/lib/pacemaker/cib/ directory and fails to come up.

There might be a better systemd way to do this but for now this seems
serviceable.
---
 .../services/cluster/pacemaker/default.nix    |  1 +
 nixos/tests/pacemaker.nix                     | 19 +++++++++++++++++--
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/cluster/pacemaker/default.nix b/nixos/modules/services/cluster/pacemaker/default.nix
index 0f37f4b754fe..c2edc04f70b5 100644
--- a/nixos/modules/services/cluster/pacemaker/default.nix
+++ b/nixos/modules/services/cluster/pacemaker/default.nix
@@ -44,6 +44,7 @@ in
     systemd.services.pacemaker = {
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
+        ExecStartPost = "${pkgs.coreutils}/bin/chown -R hacluster:pacemaker /var/lib/pacemaker";
         StateDirectory = "pacemaker";
         StateDirectoryMode = "0700";
       };
diff --git a/nixos/tests/pacemaker.nix b/nixos/tests/pacemaker.nix
index 684557614953..b1984e80fb76 100644
--- a/nixos/tests/pacemaker.nix
+++ b/nixos/tests/pacemaker.nix
@@ -86,13 +86,28 @@ import ./make-test-python.nix  ({ pkgs, lib, ... }: rec {
           break
         time.sleep(1)
 
-      current_node.log("Service running here!")
+      current_node.succeed("systemctl restart pacemaker")
+      time.sleep(10)
+
+      # wait until the service is started
+      while True:
+        output = node1.succeed("crm_resource -r cat --locate")
+        match = re.search("is running on: (.+)", output)
+        if match:
+          for machine in machines:
+            if machine.name == match.group(1):
+              current_node = machine
+          break
+        time.sleep(1)
+
+      current_node.log("Service running here after systemctl restart")
       current_node.crash()
 
       # pick another node that's still up
       for machine in machines:
         if machine.booted:
           check_node = machine
+
       # find where the service has been started next
       while True:
         output = check_node.succeed("crm_resource -r cat --locate")
@@ -105,6 +120,6 @@ import ./make-test-python.nix  ({ pkgs, lib, ... }: rec {
           break
         time.sleep(1)
 
-      next_node.log("Service migrated here!")
+      next_node.log("Service migrated here after crash")
   '';
 })
