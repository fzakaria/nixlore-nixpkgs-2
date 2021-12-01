From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nix-daemon: Use helper fn for less repetetive code
Date: Wed, 01 Dec 2021 16:10:00 +0000
Message-ID: <148165.patch.a2d73cf10367@nixpkgs.nixlore.dev>
In-Reply-To: <148165@nixpkgs.nixlore.dev>
References: <148165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148165/commits/a2d73cf103671aed49f02b9da54a7d49bc684214
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
CC: Leon Schuermann <leon@is.currently.online>
---
 nixos/modules/services/misc/nix-daemon.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index b641b5624457..b39a3c4723cd 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -560,15 +560,17 @@ in
     environment.etc."nix/machines" =
       { enable = cfg.buildMachines != [];
         text =
-          concatMapStrings (machine: with builtins;
+          concatMapStrings (machine: let
+            concatComma = lst: concatStringsSep "," lst;
+          in with builtins;
             "${lib.optionalString (!isNull machine.sshUser) "${machine.sshUser}@"}${machine.hostName} "
-            + (if !isNull machine.system then machine.system else concatStringsSep "," machine.systems)
+            + (if !isNull machine.system then machine.system else concatComma machine.systems)
             + " ${if !isNull machine.sshKey then machine.sshKey else "-"} ${toString machine.maxJobs} "
             + toString (machine.speedFactor)
             + " "
-            + concatStringsSep "," (machine.mandatoryFeatures ++ machine.supportedFeatures)
+            + concatComma (machine.mandatoryFeatures ++ machine.supportedFeatures)
             + " "
-            + concatStringsSep "," machine.mandatoryFeatures
+            + concatComma machine.mandatoryFeatures
             + "\n"
           ) cfg.buildMachines;
       };
