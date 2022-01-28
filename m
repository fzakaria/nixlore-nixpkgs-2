From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-daemon: fix buildMachines eval
Date: Fri, 28 Jan 2022 01:01:43 +0000
Message-ID: <157080.patch.268157dc83f8@nixpkgs.nixlore.dev>
In-Reply-To: <157080@nixpkgs.nixlore.dev>
References: <157080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157080/commits/268157dc83f8bbf421d983093715b6f667e976cf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-daemon.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 10f9a4afb36c..cd4408cef411 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -673,7 +673,7 @@ in
       text =
         concatMapStrings
           (machine:
-            (concatStringsSep " " [
+            (concatStringsSep " " ([
               "${optionalString (machine.sshUser != null) "${machine.sshUser}@"}${machine.hostName}"
               (if machine.system != null then machine.system else if machine.systems != [ ] then concatStringsSep "," machine.systems else "-")
               (if machine.sshKey != null then machine.sshKey else "-")
@@ -682,7 +682,7 @@ in
               (concatStringsSep "," machine.supportedFeatures)
               (concatStringsSep "," machine.mandatoryFeatures)
             ]
-            ++ optional (isNixAtLeast "2.4pre") (if machine.publicHostKey != null then machine.publicHostKey else "-"))
+            ++ optional (isNixAtLeast "2.4pre") (if machine.publicHostKey != null then machine.publicHostKey else "-")))
             + "\n"
           )
           cfg.buildMachines;
