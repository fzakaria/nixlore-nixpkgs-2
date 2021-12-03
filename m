From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/33] lib.nixos: init
Date: Fri, 03 Dec 2021 16:06:25 +0000
Message-ID: <148456.patch.18672bf2751b@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456/commits/18672bf2751bbae1d7eeec59f5f82229b79b8873
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix      |  3 +++
 nixos/nixos-core.nix | 36 ++++++++++++++++++++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 nixos/nixos-core.nix

diff --git a/lib/default.nix b/lib/default.nix
index 626a751cb10a..d699817b7da9 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -34,6 +34,9 @@ let
     options = callLibs ./options.nix;
     types = callLibs ./types.nix;
 
+    # NixOS
+    nixos = callLibs ../nixos/nixos-core.nix;
+
     # constants
     licenses = callLibs ./licenses.nix;
     systems = callLibs ./systems;
diff --git a/nixos/nixos-core.nix b/nixos/nixos-core.nix
new file mode 100644
index 000000000000..af6b502f3314
--- /dev/null
+++ b/nixos/nixos-core.nix
@@ -0,0 +1,36 @@
+{ lib }:
+
+let
+  inherit (lib.nixos) publicModules evalModules core;
+in {
+  publicModules = {
+    # Attributes that refer to modules that are unique to certain kinds of systems.
+    # For instance, some systems are bootable, some can rebuild themselves, whereas
+    # need only very minimal facilities.
+    # These form the public interface to the module graph.
+
+    invokeNixpkgs = ./modules/misc/nixpkgs.nix;
+    invokeNixpkgsImpure = { modules, ... }: {
+      imports = [ modules.invokeNixpkgs ];
+      nixpkgs.system = builtins.currentSystem;
+    };
+  };
+
+  evalModules = {
+    prefix ? [],
+    modules ? [],
+    specialArgs ? {},
+  }: lib.evalModules {
+    inherit prefix;
+    modules = modules;
+    specialArgs = {
+      modulesPath = builtins.toString ../modules;
+      modules = publicModules;
+    } // specialArgs;
+  };
+
+  core = module: evalModules {
+    modules = [ module ];
+  };
+
+}
