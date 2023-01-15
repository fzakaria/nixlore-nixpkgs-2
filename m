From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installer: include a substitutable copy of the manual
Date: Sun, 15 Jan 2023 19:08:06 +0000
Message-ID: <210966.patch.02ffa5dc4020@nixpkgs.nixlore.dev>
In-Reply-To: <210966@nixpkgs.nixlore.dev>
References: <210966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210966/commits/02ffa5dc4020fc94c809b86fbdb4c526cac91bf2
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the manual included in the installer can't be used for substitution in
the installed system because it includes installer options that are most
likely not available in the final system. add another copy of the manual
built from a minimal config to the installer for exactly such
substitution.

given this we can also reenable documentation in the installer tests,
they'll copy the newly included version of the manual instead of trying
to build it from scratch.
---
 .../modules/profiles/installation-device.nix  | 23 ++++++++++++++++++-
 nixos/tests/installer.nix                     |  2 --
 2 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
index 4d9bd69666c0..4dbcecd732e7 100644
--- a/nixos/modules/profiles/installation-device.nix
+++ b/nixos/modules/profiles/installation-device.nix
@@ -104,7 +104,28 @@ with lib;
         makeInitrdNGTool
         systemdStage1
         systemdStage1Network
-      ];
+      ] ++ (
+        # also include a copy of the manual built from a minimal config.
+        # the manual included by the installer is not sufficient alone
+        # because it contains options the installed system will likely
+        # not have (since it won't import the installer modules), so
+        # we need the second copy to avoid manual builds during install.
+        let
+          manual = (import "${pkgs.path}/nixos" {
+            configuration = {
+              boot.isContainer = true;
+              documentation.enable = true;
+              documentation.nixos.enable = true;
+            };
+          }).config.system.build.manual;
+        in [
+          manual.generatedSources
+          manual.optionsJSON
+          manual.optionsDocBook
+          manual.manpages
+          manual.manualHTML
+        ]
+      );
 
     # Show all debug messages from the kernel but don't log refused packets
     # because we have the firewall enabled. This makes installs from the
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 4bc4a3ae807e..70f5c9fa0092 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -21,8 +21,6 @@ let
             <nixpkgs/nixos/modules/testing/test-instrumentation.nix>
           ];
 
-        documentation.enable = false;
-
         # To ensure that we can rebuild the grub configuration on the nixos-rebuild
         system.extraDependencies = with pkgs; [ stdenvNoCC ];
 
