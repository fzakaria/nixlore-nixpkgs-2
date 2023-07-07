From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix*: remove not necessary imports
Date: Fri, 07 Jul 2023 09:03:19 +0000
Message-ID: <242028.patch.88d7aa56e14e@nixpkgs.nixlore.dev>
In-Reply-To: <242028@nixpkgs.nixlore.dev>
References: <242028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242028/commits/88d7aa56e14ea80d6005f3d1646bf6dad13f8673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do not really declare module dependencies anywhere else and it would
a nousance to move any file if many other referenced it without being
necessary. Also most higher level modules depend on most of the lower
level ones.
So removing this because it can only potentially cause weird issues.
---
 nixos/modules/config/nix-remote-build.nix    | 4 ----
 nixos/modules/services/system/nix-daemon.nix | 2 --
 2 files changed, 6 deletions(-)

diff --git a/nixos/modules/config/nix-remote-build.nix b/nixos/modules/config/nix-remote-build.nix
index 6bc39f3c7527..98c8fc06d2ee 100644
--- a/nixos/modules/config/nix-remote-build.nix
+++ b/nixos/modules/config/nix-remote-build.nix
@@ -50,10 +50,6 @@ let
 
 in
 {
-  imports = [
-    ./nix.nix
-  ];
-
   options = {
     nix = {
       buildMachines = mkOption {
diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
index 7e7ebd7adf84..ad86a567b7af 100644
--- a/nixos/modules/services/system/nix-daemon.nix
+++ b/nixos/modules/services/system/nix-daemon.nix
@@ -40,8 +40,6 @@ in
 
 {
   imports = [
-    ../../config/nix.nix
-
     (mkRenamedOptionModuleWith { sinceRelease = 2205; from = [ "nix" "daemonIONiceLevel" ]; to = [ "nix" "daemonIOSchedPriority" ]; })
     (mkRenamedOptionModuleWith { sinceRelease = 2211; from = [ "nix" "readOnlyStore" ]; to = [ "boot" "readOnlyNixStore" ]; })
     (mkRemovedOptionModule [ "nix" "daemonNiceLevel" ] "Consider nix.daemonCPUSchedPolicy instead.")
