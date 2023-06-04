From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] azure: Add service to signal ready at first boot
Date: Sun, 04 Jun 2023 08:48:28 +0000
Message-ID: <235902.patch.2922fc465dc8@nixpkgs.nixlore.dev>
In-Reply-To: <235902@nixpkgs.nixlore.dev>
References: <235902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235902/commits/2922fc465dc8eef28faab9e80017314a79f01316
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-init.nix | 96 ++++++++++++++++++++-
 1 file changed, 95 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/azure-init.nix b/nixos/modules/virtualisation/azure-init.nix
index 966719c2b390..c4b1d915016c 100644
--- a/nixos/modules/virtualisation/azure-init.nix
+++ b/nixos/modules/virtualisation/azure-init.nix
@@ -1,5 +1,99 @@
-{ config, lib, pkgs, ... }: {
+{ config, lib, pkgs, ... }:
+# We do not need Azure Agent,
+# see https://docs.microsoft.com/en-us/azure/virtual-machines/linux/no-agent
+let
+  signal-ready = pkgs.writeShellApplication {
+    name = "signal-ready";
+    runtimeInputs = with pkgs; [ curl ];
+    text = ''
+      attempts=1
+      until [ "$attempts" -gt 5 ]
+      do
+          echo "obtaining goal state - attempt $attempts"
+          if goalstate=$(curl --fail -v -H "x-ms-agent-name: azure-vm-register" \
+                                              -H "Content-Type: text/xml;charset=utf-8" \
+                                              -H "x-ms-version: 2012-11-30" \
+                                                 "http://168.63.129.16/machine/?comp=goalstate");
+          then
+             echo "successfully retrieved goal state"
+             retrieved_goal_state=true
+             break
+          fi
+          sleep 5
+          attempts=$((attempts+1))
+      done
+
+      if [ "$retrieved_goal_state" != "true" ]
+      then
+          echo "failed to obtain goal state - cannot register this VM"
+          exit 1
+      fi
+
+      container_id=$(grep ContainerId <<< "$goalstate" | sed 's/\s*<\/*ContainerId>//g' | sed 's/\r$//')
+      instance_id=$(grep InstanceId <<< "$goalstate" | sed 's/\s*<\/*InstanceId>//g' | sed 's/\r$//')
+
+      ready_doc=$(cat << EOF
+      <?xml version="1.0" encoding="utf-8"?>
+      <Health xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema">
+        <GoalStateIncarnation>1</GoalStateIncarnation>
+        <Container>
+          <ContainerId>$container_id</ContainerId>
+          <RoleInstanceList>
+            <Role>
+              <InstanceId>$instance_id</InstanceId>
+              <Health>
+                <State>Ready</State>
+              </Health>
+            </Role>
+          </RoleInstanceList>
+        </Container>
+      </Health>
+      EOF
+      )
+
+      attempts=1
+      until [ "$attempts" -gt 5 ]
+      do
+          echo "registering with Azure - attempt $attempts"
+          if curl --fail -v -H "x-ms-agent-name: azure-vm-register" \
+                                   -H "Content-Type: text/xml;charset=utf-8" \
+                                   -H "x-ms-version: 2012-11-30" \
+                                   -d "$ready_doc" \
+                                   "http://168.63.129.16/machine?comp=health";
+          then
+             echo "successfully register with Azure"
+             break
+          fi
+          sleep 5 # sleep to prevent throttling from wire server
+      done
+    '';
+  };
+in {
   # Azure metadata is available as a CD-ROM drive.
   # But only before azure-signal-ready.service have run
   fileSystems."/metadata".device = "/dev/cdrom";
+
+  systemd.services.azure-signal-ready = {
+    # TODO: Add enable option. So it can be disabled when azure agent is used
+    description = "Report VM ready to Azure ";
+
+    wantedBy = [ "multi-user.target" ];
+    after = [ "network-online.target" ];
+
+    path = [ signal-ready pkgs.coreutils ];
+
+    unitConfig = {
+      ConditionPathExists = "!/var/lib/reported-ready-to-azure";
+    };
+
+    serviceConfig = {
+      Type = "oneshot";
+      RemainAfterExit = true;
+    };
+
+    script = ''
+      signal-ready
+      touch /var/lib/reported-ready-to-azure
+    '';
+  };
 }
\ No newline at end of file
