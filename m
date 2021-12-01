From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nix-daemon: Use lib.optionalString instead of if-else empty string
Date: Wed, 01 Dec 2021 16:09:59 +0000
Message-ID: <148165.patch.8c5ae91e485d@nixpkgs.nixlore.dev>
In-Reply-To: <148165@nixpkgs.nixlore.dev>
References: <148165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148165/commits/8c5ae91e485dbea5ad835a888e2aa967848f4718
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
CC: Leon Schuermann <leon@is.currently.online>
---
 nixos/modules/services/misc/nix-daemon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 84ab047ed3c5..b641b5624457 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -561,7 +561,7 @@ in
       { enable = cfg.buildMachines != [];
         text =
           concatMapStrings (machine: with builtins;
-            "${if !isNull machine.sshUser then "${machine.sshUser}@" else ""}${machine.hostName} "
+            "${lib.optionalString (!isNull machine.sshUser) "${machine.sshUser}@"}${machine.hostName} "
             + (if !isNull machine.system then machine.system else concatStringsSep "," machine.systems)
             + " ${if !isNull machine.sshKey then machine.sshKey else "-"} ${toString machine.maxJobs} "
             + toString (machine.speedFactor)
