From: =?utf-8?q?Paul_T=C3=B6tterman?= <paul.totterman@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/azure-new: Fix small issues with scripts
Date: Tue, 23 May 2023 12:37:08 +0000
Message-ID: <233613.patch.1dc7dafc1e3c@nixpkgs.nixlore.dev>
In-Reply-To: <233613@nixpkgs.nixlore.dev>
References: <233613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233613/commits/1dc7dafc1e3cd20bfb80e8c264b8048e4a3937ac
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/azure-new/boot-vm.sh             | 7 +++----
 .../scripts/azure-new/examples/basic/system.nix            | 3 ++-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/maintainers/scripts/azure-new/boot-vm.sh b/nixos/maintainers/scripts/azure-new/boot-vm.sh
index 1ce3a5f9db1e..e5a2e57145bb 100755
--- a/nixos/maintainers/scripts/azure-new/boot-vm.sh
+++ b/nixos/maintainers/scripts/azure-new/boot-vm.sh
@@ -8,7 +8,7 @@ group="nixos-test-vm"
 vm_size="Standard_D2s_v3";  os_size=42;
 
 # ensure group
-az group create --location "westus2" --name "${group}"
+az group create --location "${location}" --name "${group}"
 group_id="$(az group show --name "${group}" -o tsv --query "[id]")"
 
 # (optional) identity
@@ -30,7 +30,6 @@ az vm create \
   --os-disk-size-gb "${os_size}" \
   --image "${image}" \
   --admin-username "${USER}" \
-  --location "westus2" \
+  --location "${location}" \
   --storage-sku "Premium_LRS" \
-  --ssh-key-values "$(ssh-add -L)"
-
+  --ssh-key-values "$(ssh-add -L | grep ssh-rsa)"
diff --git a/nixos/maintainers/scripts/azure-new/examples/basic/system.nix b/nixos/maintainers/scripts/azure-new/examples/basic/system.nix
index d1044802e1f0..1ae594841419 100644
--- a/nixos/maintainers/scripts/azure-new/examples/basic/system.nix
+++ b/nixos/maintainers/scripts/azure-new/examples/basic/system.nix
@@ -15,6 +15,7 @@ in
     isNormalUser = true;
     home = "/home/${username}";
     description = "Azure NixOS Test User";
+    extraGroups = [ "wheel" ];
     openssh.authorizedKeys.keys = [ (builtins.readFile ~/.ssh/id_ed25519.pub) ];
   };
   nix.settings.trusted-users = [ username ];
@@ -24,7 +25,7 @@ in
   boot.kernelPackages = pkgs.linuxPackages_latest;
 
   # test user doesn't have a password
-  services.openssh.passwordAuthentication = false;
+  services.openssh.settings.PasswordAuthentication = false;
   security.sudo.wheelNeedsPassword = false;
 
   environment.systemPackages = with pkgs; [
