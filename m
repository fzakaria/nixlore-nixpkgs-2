From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix: allow specifying a protocol for a remote-builder when using `pkgs.nixUnstable`
Date: Fri, 16 Oct 2020 20:30:08 +0000
Message-ID: <100756.patch.366e82d0b5c2@nixpkgs.nixlore.dev>
In-Reply-To: <100756@nixpkgs.nixlore.dev>
References: <100756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100756/commits/366e82d0b5c2488f558ea87b542bb22bd1a1bd40
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-daemon.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index ed05882a6343..77e6e1b30591 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -202,6 +202,14 @@ in
                 The hostname of the build machine.
               '';
             };
+            protocol = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              example = "ssh-ng";
+              description = ''
+                Which protocol to use for the remote machine.
+              '';
+            };
             system = mkOption {
               type = types.nullOr types.str;
               default = null;
@@ -500,6 +508,15 @@ in
 
   config = {
 
+    assertions = [
+      { assertion = versionOlder cfg.package.version "2.4" -> all (x: x.protocol == null) cfg.buildMachines;
+        message = ''
+          When using Nix <2.4, specifying a protocol for a buildMachine in
+          `nix.buildMachines` is not supported!
+        '';
+      }
+    ];
+
     nix.binaryCachePublicKeys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
     nix.binaryCaches = [ "https://cache.nixos.org/" ];
 
@@ -522,7 +539,8 @@ in
       { enable = cfg.buildMachines != [];
         text =
           concatMapStrings (machine:
-            "${if machine.sshUser != null then "${machine.sshUser}@" else ""}${machine.hostName} "
+            (optionalString (machine.protocol != null) "${machine.protocol}://")
+            + "${if machine.sshUser != null then "${machine.sshUser}@" else ""}${machine.hostName} "
             + (if machine.system != null then machine.system else concatStringsSep "," machine.systems)
             + " ${if machine.sshKey != null then machine.sshKey else "-"} ${toString machine.maxJobs} "
             + toString (machine.speedFactor)
