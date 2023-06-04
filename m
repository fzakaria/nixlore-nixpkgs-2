From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] azure: Create admin create user form azure config
Date: Sun, 04 Jun 2023 08:48:30 +0000
Message-ID: <235902.patch.0beced839b08@nixpkgs.nixlore.dev>
In-Reply-To: <235902@nixpkgs.nixlore.dev>
References: <235902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235902/commits/0beced839b088c23c828a39fdb87fae483ba1380
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-init.nix | 49 +++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/nixos/modules/virtualisation/azure-init.nix b/nixos/modules/virtualisation/azure-init.nix
index 51765f52246c..a33441799919 100644
--- a/nixos/modules/virtualisation/azure-init.nix
+++ b/nixos/modules/virtualisation/azure-init.nix
@@ -100,6 +100,55 @@ in {
     '';
   };
 
+  systemd.services.azure-create-admin-user =
+  # TODO: Add enable option
+  let
+    create-admin-user = pkgs.writeShellApplication {
+      name = "create-admin-user";
+      runtimeInputs = with pkgs; [ shadow ];
+      text = ''
+        # Metadata mounted from cdrom. Only available before signal-reday is sent.
+        OVE_ENV=/metadata/ovf-env.xml
+
+        AZURE_USER=$(grep -oP "(?<=<UserName>).*(?=</UserName>)" "$OVE_ENV")
+
+        echo "Create user $AZURE_USER from azure init config"
+        useradd --create-home "$AZURE_USER"
+
+        echo "Add user $AZURE_USER to wheel group"
+        usermod -aG wheel "$AZURE_USER"
+
+        if PASSWORD=$(grep -oP "(?<=<UserPassword>).*(?=</UserPassword>)" "$OVE_ENV");
+        then
+          echo "Set password for user $AZURE_USER from azure init config"
+          echo "$AZURE_USER:$PASSWORD" | chpasswd
+        else
+          echo "No password found for user $AZURE_USER"
+        fi
+      '';
+    };
+  in {
+    description = "Create admin user with username and passoword from azure config at vm creation";
+
+    wantedBy = [ "azure-signal-ready.service" ];
+    before = [ "azure-signal-ready.service" ];
+
+    unitConfig = {
+      ConditionPathExists = "/metadata/ovf-env.xml";
+    };
+
+    path = [ create-admin-user ];
+
+    serviceConfig = {
+      Type = "oneshot";
+      RemainAfterExit = true;
+    };
+
+    script = ''
+      create-admin-user
+    '';
+  };
+
   systemd.services.azure-signal-ready = {
     # TODO: Add enable option. So it can be disabled when azure agent is used
     description = "Report VM ready to Azure ";
