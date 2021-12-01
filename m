From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nix-daemon: Use builtins.isNull for conditional
Date: Wed, 01 Dec 2021 16:09:58 +0000
Message-ID: <148165.patch.65cef5eca387@nixpkgs.nixlore.dev>
In-Reply-To: <148165@nixpkgs.nixlore.dev>
References: <148165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148165/commits/65cef5eca3870a8b007f3a9685d9362eb86cd92c
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
CC: Leon Schuermann <leon@is.currently.online>
---
 nixos/modules/services/misc/nix-daemon.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index a3e0f3e0d120..84ab047ed3c5 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -560,10 +560,10 @@ in
     environment.etc."nix/machines" =
       { enable = cfg.buildMachines != [];
         text =
-          concatMapStrings (machine:
-            "${if machine.sshUser != null then "${machine.sshUser}@" else ""}${machine.hostName} "
-            + (if machine.system != null then machine.system else concatStringsSep "," machine.systems)
-            + " ${if machine.sshKey != null then machine.sshKey else "-"} ${toString machine.maxJobs} "
+          concatMapStrings (machine: with builtins;
+            "${if !isNull machine.sshUser then "${machine.sshUser}@" else ""}${machine.hostName} "
+            + (if !isNull machine.system then machine.system else concatStringsSep "," machine.systems)
+            + " ${if !isNull machine.sshKey then machine.sshKey else "-"} ${toString machine.maxJobs} "
             + toString (machine.speedFactor)
             + " "
             + concatStringsSep "," (machine.mandatoryFeatures ++ machine.supportedFeatures)
