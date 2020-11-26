From: "Kai Wohlfahrt" <kai.wohlfahrt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] nixos/pam: Fix PR nits
Date: Thu, 26 Nov 2020 23:53:27 +0000
Message-ID: <105098.patch.633b522a7540@nixpkgs.nixlore.dev>
In-Reply-To: <105098@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098/commits/633b522a7540bbc0860ea71f94a00e0c8d62040e
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 84acc6ee42a7..f6c6a5e2dfb4 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -448,7 +448,7 @@ let
           path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so";
         }) ++
         (optional cfg.rootOK {control = "sufficient"; path = "pam_rootok.so";}) ++
-        (optional cfg.requireWheel { control = "required"; path = "pam_wheel.so use_uid"; }) ++
+        (optional cfg.requireWheel { control = "required"; path = "pam_wheel.so"; arguments=["use_uid"]; }) ++
         (optional cfg.logFailures {control = "required"; path = "pam_tally.so";}) ++
         (optional (config.security.pam.enableSSHAgentAuth && cfg.sshAgentAuth) {
           control = "sufficient";
@@ -652,9 +652,6 @@ let
     ));
   in concatStringsSep "\n" (flatten (mapAttrsToList (type: map (entryToString type)) entries));
 in {
-
-  imports = [(mkRenamedOptionModule [ "security" "pam" "enableU2F" ] [ "security" "pam" "u2f" "enable" ])];
-
   ###### interface
 
   options = {
