From: "ElXreno" <elxreno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bees: 0.6.3 -> 0.6.5
Date: Sat, 05 Jun 2021 15:22:38 +0000
Message-ID: <125810.patch.7b9df389829d@nixpkgs.nixlore.dev>
In-Reply-To: <125810@nixpkgs.nixlore.dev>
References: <125810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125810/commits/7b9df389829d3f5a30fa37c9e336a666a7c6ad91
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change-Id: I1866eab9c348d9c10219290ecba698121a32d128
---
 nixos/modules/services/misc/bees.nix    | 5 +++--
 pkgs/tools/filesystems/bees/default.nix | 4 ++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/bees.nix b/nixos/modules/services/misc/bees.nix
index 84b3538e832c..6b8cae84642f 100644
--- a/nixos/modules/services/misc/bees.nix
+++ b/nixos/modules/services/misc/bees.nix
@@ -104,10 +104,11 @@ in
             configOptsStr = escapeShellArgs configOpts;
           in
           {
-            # Values from https://github.com/Zygo/bees/blob/v0.6.1/scripts/beesd@.service.in
+            # Values from https://github.com/Zygo/bees/blob/v0.6.5/scripts/beesd@.service.in
             ExecStart = "${pkgs.bees}/bin/bees-service-wrapper run ${configOptsStr} -- --no-timestamps ${escapeShellArgs fs.extraOptions}";
             ExecStopPost = "${pkgs.bees}/bin/bees-service-wrapper cleanup ${configOptsStr}";
             CPUAccounting = true;
+            CPUSchedulingPolicy = "batch";
             CPUWeight = 12;
             IOSchedulingClass = "idle";
             IOSchedulingPriority = 7;
@@ -119,7 +120,7 @@ in
             Restart = "on-abnormal";
             StartupCPUWeight = 25;
             StartupIOWeight = 25;
-            SyslogIdentifier = "bees"; # would otherwise be "bees-service-wrapper"
+            SyslogIdentifier = "beesd"; # would otherwise be "bees-service-wrapper"
           };
         wantedBy = [ "multi-user.target" ];
       })
diff --git a/pkgs/tools/filesystems/bees/default.nix b/pkgs/tools/filesystems/bees/default.nix
index 5a3d6474c854..c82ea23debd9 100644
--- a/pkgs/tools/filesystems/bees/default.nix
+++ b/pkgs/tools/filesystems/bees/default.nix
@@ -14,13 +14,13 @@ let
 
   bees = stdenv.mkDerivation rec {
     pname = "bees";
-    version = "0.6.3";
+    version = "0.6.5";
 
     src = fetchFromGitHub {
       owner = "Zygo";
       repo = "bees";
       rev = "v${version}";
-      sha256 = "sha256-brEjr7lhmKDCIDeLq+XP+ZTxv1RvwoUlszMSEYygxv8=";
+      sha256 = "11ppbf23b8ngzfy02am0skxlybzmgsp6kna21jimb01x9pp1q7l7";
     };
 
     buildInputs = [
