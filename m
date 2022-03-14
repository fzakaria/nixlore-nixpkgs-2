From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/lxc-container: move logic for passwordless login to hydra image only
Date: Mon, 14 Mar 2022 16:01:34 +0000
Message-ID: <164129.patch.fe8394eecdf3@nixpkgs.nixlore.dev>
In-Reply-To: <164129@nixpkgs.nixlore.dev>
References: <164129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164129/commits/fe8394eecdf32015fe1086571e8ef2b56409f601
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/lxc-image.nix     | 14 --------------
 .../virtualisation/lxc-passwordless-login.nix  | 18 ++++++++++++++++++
 nixos/release.nix                              |  2 ++
 3 files changed, 20 insertions(+), 14 deletions(-)
 create mode 100644 nixos/modules/virtualisation/lxc-passwordless-login.nix

diff --git a/nixos/modules/virtualisation/lxc-image.nix b/nixos/modules/virtualisation/lxc-image.nix
index 586e66e33dbe..74cc20036484 100644
--- a/nixos/modules/virtualisation/lxc-image.nix
+++ b/nixos/modules/virtualisation/lxc-image.nix
@@ -123,19 +123,5 @@ in
         # nixos-rebuild also requires a "system" profile
         ${config.nix.package.out}/bin/nix-env -p /nix/var/nix/profiles/system --set /run/current-system
       '';
-
-    # Allow the user to login as root without password.
-    users.users.root.initialHashedPassword = mkOverride 150 "";
-
-    # Some more help text.
-    services.getty.helpLine =
-      ''
-
-        Log in as "root" with an empty password.
-      '';
-
-    # Containers should be light-weight, so start sshd on demand.
-    services.openssh.enable = mkDefault true;
-    services.openssh.startWhenNeeded = mkDefault true;
   };
 }
diff --git a/nixos/modules/virtualisation/lxc-passwordless-login.nix b/nixos/modules/virtualisation/lxc-passwordless-login.nix
new file mode 100644
index 000000000000..0d5798edd3de
--- /dev/null
+++ b/nixos/modules/virtualisation/lxc-passwordless-login.nix
@@ -0,0 +1,18 @@
+{ lib, ... }:{
+
+  # Allow the user to login as root without password.
+  users.users.root.initialHashedPassword = lib.mkOverride 150 "";
+
+  # Some more help text.
+  services.getty.helpLine =
+    ''
+
+      Log in as "root" with an empty password.
+    '';
+
+  # Containers should be light-weight, so start sshd on demand.
+  services.openssh.enable = lib.mkDefault true;
+  services.openssh.startWhenNeeded = lib.mkDefault true;
+
+}
+
diff --git a/nixos/release.nix b/nixos/release.nix
index 2aca744e6d2c..d946e088cfcc 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -282,6 +282,7 @@ in rec {
         [ configuration
           versionModule
           ./maintainers/scripts/lxd/lxd-image.nix
+          ./virtualisation/lxc-passwordless-login.nix
         ];
     }).config.system.build.tarball)
 
@@ -298,6 +299,7 @@ in rec {
         [ configuration
           versionModule
           ./maintainers/scripts/lxd/lxd-image.nix
+          ./virtualisation/lxc-passwordless-login.nix
         ];
     }).config.system.build.metadata)
 
