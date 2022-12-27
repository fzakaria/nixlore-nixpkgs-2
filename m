From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] darwin.builder: Avoid unnecessary dependency on stateVersion
Date: Tue, 27 Dec 2022 11:27:19 +0000
Message-ID: <207958.patch.30548793ab82@nixpkgs.nixlore.dev>
In-Reply-To: <207958@nixpkgs.nixlore.dev>
References: <207958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207958/commits/30548793ab82c2a57239f71a413fd869cd67b300
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/macos-builder.nix | 29 +++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
index 15fad007bd3e..edb53cc0da10 100644
--- a/nixos/modules/profiles/macos-builder.nix
+++ b/nixos/modules/profiles/macos-builder.nix
@@ -11,6 +11,17 @@ in
 
 { imports = [
     ../virtualisation/qemu-vm.nix
+
+    # Avoid a dependency on stateVersion
+    {
+      disabledModules = [
+        ../virtualisation/nixos-containers.nix
+        ../services/x11/desktop-managers/xterm.nix
+      ];
+      config = {
+      };
+      options.boot.isContainer = lib.mkOption { default = false; internal = true; };
+    }
   ];
 
   # The builder is not intended to be used interactively
@@ -97,7 +108,23 @@ in
     # To prevent gratuitous rebuilds on each change to Nixpkgs
     nixos.revision = null;
 
-    stateVersion = "22.05";
+    stateVersion = lib.mkDefault (throw ''
+      The macOS linux builder should not need a stateVersion to be set, but a module
+      has accessed stateVersion nonetheless.
+      Please inspect the trace of the following command to figure out which module
+      has a dependency on stateVersion.
+
+        nix-instantiate --argstr system x86_64-darwin -A darwin.builder --show-trace
+
+      or
+
+        nix-instantiate --argstr system aarch64-darwin -A darwin.builder --show-trace
+
+      If this error occurred while evaluating the static part of the option
+      documentation, the problem may be fixed by adding defaultText to an option.
+      Otherwise, the dependency should be removed. As a last resort, stateVersion
+      may be hardcoded in the darwin.builder package by replacing this exception.
+    '');
   };
 
   users.users."${user}"= {
