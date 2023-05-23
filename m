From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] hercules-ci-agent: Improve passthru tests
Date: Tue, 23 May 2023 12:18:06 +0000
Message-ID: <233610.patch.2156207a9abc@nixpkgs.nixlore.dev>
In-Reply-To: <233610@nixpkgs.nixlore.dev>
References: <233610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233610/commits/2156207a9abc341cca62bfd7b9e8793b9e972fc9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0d405840d3ccd2eb2d1d5adec46bb9b72f1674b4)
---
 .../hercules-ci-agent/default.nix             | 25 +++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix b/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix
index b4a783765df9..a1ed3d6ebe72 100644
--- a/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix
+++ b/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix
@@ -22,10 +22,31 @@ in pkg.overrideAttrs (o: {
     };
     passthru = o.passthru // {
       # Does not test the package, but evaluation of the related NixOS module.
-      tests.nixos-minimal-config = nixos {
+      tests.nixos-simple-config = (nixos {
         boot.loader.grub.enable = false;
         fileSystems."/".device = "bogus";
         services.hercules-ci-agent.enable = true;
-      };
+        # Dummy value for testing only.
+        system.stateVersion = lib.trivial.release; # TEST ONLY
+      }).config.system.build.toplevel;
+
+      tests.nixos-many-options-config = (nixos ({ pkgs, ... }: {
+        boot.loader.grub.enable = false;
+        fileSystems."/".device = "bogus";
+        services.hercules-ci-agent = {
+          enable = true;
+          package = pkgs.hercules-ci-agent;
+          settings = {
+            workDirectory = "/var/tmp/hci";
+            binaryCachesPath = "/var/keys/binary-caches.json";
+            labels.foo.bar.baz = "qux";
+            labels.qux = ["q" "u"];
+            apiBaseUrl = "https://hci.dev.biz.example.com";
+            concurrentTasks = 42;
+          };
+        };
+        # Dummy value for testing only.
+        system.stateVersion = lib.trivial.release; # TEST ONLY
+      })).config.system.build.toplevel;
     };
   })
