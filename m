From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] nixos/*nix*: Add imports as inherently necessary
Date: Tue, 18 Jul 2023 14:14:21 +0000
Message-ID: <244167.patch.ce70b4c9a22c@nixpkgs.nixlore.dev>
In-Reply-To: <244167@nixpkgs.nixlore.dev>
References: <244167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244167/commits/ce70b4c9a22c7c7a3888565b5ef33bc34033416e
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Albeit not technically necessary because of nixos//module-list.nix

(cherry picked from commit 07de9b62cce851d0dbb707c082957d00a202f47e)
---
 nixos/modules/config/nix-remote-build.nix    | 4 ++++
 nixos/modules/services/system/nix-daemon.nix | 2 ++
 2 files changed, 6 insertions(+)

diff --git a/nixos/modules/config/nix-remote-build.nix b/nixos/modules/config/nix-remote-build.nix
index 2a30bbdc746d..c5ffcc8cf0aa 100644
--- a/nixos/modules/config/nix-remote-build.nix
+++ b/nixos/modules/config/nix-remote-build.nix
@@ -43,6 +43,10 @@ let
 
 in
 {
+  imports = [
+    ./nix.nix
+  ];
+
   options = {
     nix = {
       buildMachines = mkOption {
diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
index 51b87bf585c4..72e177dd1775 100644
--- a/nixos/modules/services/system/nix-daemon.nix
+++ b/nixos/modules/services/system/nix-daemon.nix
@@ -33,6 +33,8 @@ in
 
 {
   imports = [
+    ../../config/nix.nix
+
     (mkRenamedOptionModuleWith { sinceRelease = 2205; from = [ "nix" "daemonIONiceLevel" ]; to = [ "nix" "daemonIOSchedPriority" ]; })
     (mkRenamedOptionModuleWith { sinceRelease = 2211; from = [ "nix" "readOnlyStore" ]; to = [ "boot" "readOnlyNixStore" ]; })
     (mkRemovedOptionModule [ "nix" "daemonNiceLevel" ] "Consider nix.daemonCPUSchedPolicy instead.")
