From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualbox: add base image for nixops
Date: Mon, 07 Sep 2020 07:32:23 +0000
Message-ID: <97335.patch.aef5c9258599@nixpkgs.nixlore.dev>
In-Reply-To: <97335@nixpkgs.nixlore.dev>
References: <97335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97335/commits/aef5c92585995a95bf4041e9a40f4f1ec3903326
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/virtualbox-image.nix       | 50 +++++++++++++++++++
 nixos/release.nix                             | 11 ++++
 2 files changed, 61 insertions(+)

diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
index fa580e8b42d6..57101d66204a 100644
--- a/nixos/modules/virtualisation/virtualbox-image.nix
+++ b/nixos/modules/virtualisation/virtualbox-image.nix
@@ -166,6 +166,56 @@ in {
         '';
     };
 
+    system.build.nixopsVboxImage =
+      let
+        machine = import ../../../nixos {
+          system = "x86_64-linux";
+          # config taken from "${pkgs.nixops}/share/nix/nixops/virtualbox-image-nixops.nix"
+          configuration =
+            { config, ... }:
+            let
+              clientKeyPath = "/root/.vbox-nixops-client-key";
+            in
+            { imports = [ ./virtualbox-image.nix ];
+              services.openssh.enable = true;
+              systemd.services.get-vbox-nixops-client-key = {
+                description = "Get NixOps SSH Key";
+                wantedBy = [ "multi-user.target" ];
+                before = [ "sshd.service" ];
+                requires = [ "dev-vboxguest.device" ];
+                after = [ "dev-vboxguest.device" ];
+                path = [ config.boot.kernelPackages.virtualboxGuestAdditions ];
+                script = ''
+                  set -o pipefail
+                  VBoxControl -nologo guestproperty get /VirtualBox/GuestInfo/Charon/ClientPublicKey | sed 's/Value: //' > ${clientKeyPath}.tmp
+                  mv ${clientKeyPath}.tmp ${clientKeyPath}
+
+                  if [[ ! -f /etc/ssh/ssh_host_ed25519_key ]]; then
+                    VBoxControl -nologo guestproperty get /VirtualBox/GuestInfo/NixOps/PrivateHostEd25519Key | sed 's/Value: //' > /etc/ssh/ssh_host_ed25519_key.tmp
+                    mv /etc/ssh/ssh_host_ed25519_key.tmp /etc/ssh/ssh_host_ed25519_key
+                    chmod 0600 /etc/ssh/ssh_host_ed25519_key
+                  fi
+                '';
+              };
+              services.openssh.authorizedKeysFiles = [ ".vbox-nixops-client-key" ];
+              boot.vesa = false;
+              boot.loader.timeout = 1;
+              # VirtualBox doesn't seem to lease IP addresses persistently, so we
+              # may get a different IP address if dhcpcd is restarted.  So don't
+              # restart dhcpcd.
+              systemd.services.dhcpcd.restartIfChanged = false;
+            };
+        };
+        ova = machine.config.system.build.virtualBoxOVA;
+      in pkgs.runCommand
+        "virtualbox-nixops-image-${machine.config.system.nixos.version}"
+        { nativeBuildInputs = [ ova ]; }
+        ''
+          mkdir ova
+          tar -xf ${ova}/*.ova -C ova
+          mv ova/nixos*.vmdk $out
+        '';
+
     fileSystems = {
       "/" = {
         device = "/dev/disk/by-label/nixos";
diff --git a/nixos/release.nix b/nixos/release.nix
index 1f5c15812695..eacf4a1ddea3 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -224,6 +224,17 @@ in rec {
   );
 
 
+  # A virtualbox base image to use with nixops
+  nixopsVboxImage =
+
+    with import ./.. { system = "x86_64-linux"; };
+
+    hydraJob ((import lib/eval-config.nix {
+      inherit system;
+      modules = [ ./modules/virtualisation/virtualbox-image.nix ];
+    }).config.system.build.nixopsVboxImage);
+
+
   # Ensure that all packages used by the minimal NixOS config end up in the channel.
   dummy = forAllSystems (system: pkgs.runCommand "dummy"
     { toplevel = (import lib/eval-config.nix {
