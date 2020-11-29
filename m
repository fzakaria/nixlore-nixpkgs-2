From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] security.pam.modules.limits: use a set instead of a list
Date: Sun, 29 Nov 2020 05:05:56 +0000
Message-ID: <105319.patch.46ca0d46b107@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/46ca0d46b1078948b47f4ce25c99e50a7d52c4fc
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 nixos/modules/security/pam/modules/limits.nix | 4 ++--
 nixos/modules/services/audio/jack.nix         | 8 ++++----
 nixos/modules/services/monitoring/netdata.nix | 8 ++++----
 3 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/security/pam/modules/limits.nix b/nixos/modules/security/pam/modules/limits.nix
index 1a77904100a8..f4c046102561 100644
--- a/nixos/modules/security/pam/modules/limits.nix
+++ b/nixos/modules/security/pam/modules/limits.nix
@@ -60,7 +60,7 @@ let
   };
 
   moduleOption = mkOption {
-    type = with types; listOf (submodule limitSubmodule);
+    type = with types; attrsOf (submodule limitSubmodule);
     default = [];
     description = ''
       Define resource limits that should apply to users or groups.
@@ -79,7 +79,7 @@ let
   makeLimitsConf = limits: pkgs.writeText "limits.conf"
     (concatMapStringsSep "\n" ({ domain, type, item, value }:
       "${domain} ${type} ${item} ${toString value}")
-    limits);
+    (attrValues limits));
 in
 {
   options = {
diff --git a/nixos/modules/services/audio/jack.nix b/nixos/modules/services/audio/jack.nix
index 63f74fce396b..edabc848220c 100644
--- a/nixos/modules/services/audio/jack.nix
+++ b/nixos/modules/services/audio/jack.nix
@@ -226,10 +226,10 @@ in {
         isSystemUser = true;
       };
       # http://jackaudio.org/faq/linux_rt_config.html
-      security.pam.modules.limits = [
-        { domain = "@jackaudio"; type = "-"; item = "rtprio"; value = 99; }
-        { domain = "@jackaudio"; type = "-"; item = "memlock"; value = "unlimited"; }
-      ];
+      security.pam.modules.limits = {
+        jackRtprio = { domain = "@jackaudio"; type = "-"; item = "rtprio"; value = 99; };
+        jackMemlock = { domain = "@jackaudio"; type = "-"; item = "memlock"; value = "unlimited"; };
+      };
       users.groups.jackaudio = {};
 
       environment = {
diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 6fae711b2f2b..32644158ae61 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -219,10 +219,10 @@ in {
       permissions = "u+rx,g+rx,o-rx";
     };
 
-    security.pam.modules.limits = [
-      { domain = "netdata"; type = "soft"; item = "nofile"; value = 10000; }
-      { domain = "netdata"; type = "hard"; item = "nofile"; value = 30000; }
-    ];
+    security.pam.modules.limits = {
+      netdataSoft = { domain = "netdata"; type = "soft"; item = "nofile"; value = 10000; };
+      netdataHard = { domain = "netdata"; type = "hard"; item = "nofile"; value = 30000; };
+    };
 
     users.users = optionalAttrs (cfg.user == defaultUser) {
       ${defaultUser} = {
