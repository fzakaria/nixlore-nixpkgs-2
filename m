From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixosTests.installer: Make sure we boot into the config we generated
Date: Wed, 19 Jul 2023 14:03:00 +0000
Message-ID: <244354.patch.0c13377ddd04@nixpkgs.nixlore.dev>
In-Reply-To: <244354@nixpkgs.nixlore.dev>
References: <244354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244354/commits/0c13377ddd04bd832711605e84f1f940b38ee811
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 218ef2f4059f7b031f93cd4ac3fab9a3faf81b8b)
---
 nixos/tests/installer.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 28b93472263f..90e097c3f25b 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -21,6 +21,8 @@ let
             <nixpkgs/nixos/modules/testing/test-instrumentation.nix>
           ];
 
+        networking.hostName = "thatworked";
+
         documentation.enable = false;
 
         # To ensure that we can rebuild the grub configuration on the nixos-rebuild
@@ -232,6 +234,11 @@ let
       machine = create_machine_named("boot-after-rebuild-switch")
       ${preBootCommands}
       machine.wait_for_unit("network.target")
+
+      # Sanity check, is it the configuration.nix we generated?
+      hostname = machine.succeed("hostname").strip()
+      assert hostname == "thatworked"
+
       ${postBootCommands}
       machine.shutdown()
 
