From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] azure: Add get hostname service
Date: Sun, 04 Jun 2023 08:48:29 +0000
Message-ID: <235902.patch.b28f22e24baa@nixpkgs.nixlore.dev>
In-Reply-To: <235902@nixpkgs.nixlore.dev>
References: <235902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235902/commits/b28f22e24baade99b01c12b60e8aa7280f1474bb
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-init.nix | 27 +++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/nixos/modules/virtualisation/azure-init.nix b/nixos/modules/virtualisation/azure-init.nix
index c4b1d915016c..51765f52246c 100644
--- a/nixos/modules/virtualisation/azure-init.nix
+++ b/nixos/modules/virtualisation/azure-init.nix
@@ -73,6 +73,33 @@ in {
   # But only before azure-signal-ready.service have run
   fileSystems."/metadata".device = "/dev/cdrom";
 
+  systemd.services.azure-get-hostname = {
+    # TODO: Add enable option
+    # https://docs.microsoft.com/en-us/azure/virtual-machines/linux/instance-metadata-service?tabs=linux
+    description = "Get hostname from Azure";
+
+    wantedBy = [ "azure-signal-ready.service" ];
+    before = [ "azure-signal-ready.service" ];
+    after = [ "network-online.target" ];
+
+    path = [ pkgs.hostname pkgs.curl ];
+
+    unitConfig = {
+      ConditionPathExists = "!/etc/hostname";
+    };
+
+    serviceConfig = {
+      Type = "oneshot";
+      RemainAfterExit = true;
+    };
+
+    script = ''
+      AZURE_HOSTNAME=$(curl -H Metadata:true --noproxy "*" "http://169.254.169.254/metadata/instance/compute/name?api-version=2021-10-01&format=text")
+      hostname "$AZURE_HOSTNAME"
+      echo "$AZURE_HOSTNAME" > /etc/hostname
+    '';
+  };
+
   systemd.services.azure-signal-ready = {
     # TODO: Add enable option. So it can be disabled when azure agent is used
     description = "Report VM ready to Azure ";
