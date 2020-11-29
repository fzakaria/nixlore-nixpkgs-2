From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] security.pam.modules: fix modules that weren't exposing their configuration properly
Date: Sun, 29 Nov 2020 05:06:05 +0000
Message-ID: <105319.patch.3bde7cec6694@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/3bde7cec6694edbc1ad37cbf192d1ba5208de835
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 .../modules/security/pam/modules/default.nix  | 38 +++++++++----------
 .../modules/security/pam/modules/kwallet.nix  |  2 +-
 .../security/pam/modules/make-home-dir.nix    |  2 +-
 nixos/modules/security/pam/modules/oath.nix   |  2 +-
 nixos/modules/security/pam/modules/u2f.nix    |  2 +-
 5 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/security/pam/modules/default.nix b/nixos/modules/security/pam/modules/default.nix
index bbd09371e31a..6979ba8526a4 100644
--- a/nixos/modules/security/pam/modules/default.nix
+++ b/nixos/modules/security/pam/modules/default.nix
@@ -170,26 +170,26 @@ in
   };
 
   imports = [
-   ./app-armor.nix
-   ./duo-security.nix
-   ./ecryptfs.nix
-   ./fprintd.nix
-   ./gnome-keyring.nix
-   ./gnupg.nix
-   ./google-authenticator.nix
-   ./google-os-login.nix
-   ./kwallet.nix
-   ./limits.nix
-   ./make-home-dir.nix
-   ./motd.nix
-   ./oath.nix
-   ./otpw.nix
-   ./p11.nix
-   ./pam_mount.nix
-   ./ssh-agent.nix
+    ./app-armor.nix
+    ./duo-security.nix
+    ./ecryptfs.nix
+    ./fprintd.nix
+    ./gnome-keyring.nix
+    ./gnupg.nix
+    ./google-authenticator.nix
+    ./google-os-login.nix
+    ./kwallet.nix
+    ./limits.nix
+    ./make-home-dir.nix
+    ./motd.nix
+    ./oath.nix
+    ./otpw.nix
+    ./p11.nix
+    ./pam_mount.nix
+    ./ssh-agent.nix
     ./u2f.nix
     ./unix.nix
-   ./usb.nix
-   ./yubico.nix
+    ./usb.nix
+    ./yubico.nix
   ];
 }
diff --git a/nixos/modules/security/pam/modules/kwallet.nix b/nixos/modules/security/pam/modules/kwallet.nix
index c1bdac8ef7f1..ee742f89c806 100644
--- a/nixos/modules/security/pam/modules/kwallet.nix
+++ b/nixos/modules/security/pam/modules/kwallet.nix
@@ -46,7 +46,7 @@ in
 {
   options = {
     security.pam = utils.pam.mkPamModule {
-      inherit name mkModuleOptions;
+      inherit name mkModuleOptions mkAuthConfig mkSessionConfig;
       mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
     };
   };
diff --git a/nixos/modules/security/pam/modules/make-home-dir.nix b/nixos/modules/security/pam/modules/make-home-dir.nix
index 6586fa6269fc..4cfb7f334ae2 100644
--- a/nixos/modules/security/pam/modules/make-home-dir.nix
+++ b/nixos/modules/security/pam/modules/make-home-dir.nix
@@ -45,7 +45,7 @@ in
 {
   options = {
     security.pam = utils.pam.mkPamModule {
-      inherit name mkModuleOptions;
+      inherit name mkModuleOptions mkSessionConfig;
       mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
     };
   };
diff --git a/nixos/modules/security/pam/modules/oath.nix b/nixos/modules/security/pam/modules/oath.nix
index 040b5b723024..3106298ad05b 100644
--- a/nixos/modules/security/pam/modules/oath.nix
+++ b/nixos/modules/security/pam/modules/oath.nix
@@ -62,7 +62,7 @@ in
 {
   options = {
     security.pam = utils.pam.mkPamModule {
-      inherit name mkModuleOptions;
+      inherit name mkModuleOptions mkAuthConfig;
       mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
     };
   };
diff --git a/nixos/modules/security/pam/modules/u2f.nix b/nixos/modules/security/pam/modules/u2f.nix
index 45d7d3def1c4..20d37469c0dc 100644
--- a/nixos/modules/security/pam/modules/u2f.nix
+++ b/nixos/modules/security/pam/modules/u2f.nix
@@ -123,7 +123,7 @@ in
 {
   options = {
     security.pam = utils.pam.mkPamModule {
-      inherit name mkModuleOptions;
+      inherit name mkModuleOptions mkAuthConfig;
       mkSvcConfigCondition = svcCfg: svcCfg.modules.${name}.enable;
     };
   };
