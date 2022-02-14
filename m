From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] flake: add Nixpkgs default arguments as input
Date: Mon, 14 Feb 2022 22:27:16 +0000
Message-ID: <160061.patch.fd55dc9c6b49@nixpkgs.nixlore.dev>
In-Reply-To: <160061@nixpkgs.nixlore.dev>
References: <160061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160061/commits/fd55dc9c6b4936da233c0bdf3af82de528b96179
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.lock | 27 +++++++++++++++++++++++++++
 flake.nix  | 18 ++++++++++++++++--
 2 files changed, 43 insertions(+), 2 deletions(-)
 create mode 100644 flake.lock

diff --git a/flake.lock b/flake.lock
new file mode 100644
index 000000000000..119e022df075
--- /dev/null
+++ b/flake.lock
@@ -0,0 +1,27 @@
+{
+  "nodes": {
+    "parameters": {
+      "locked": {
+        "lastModified": 1644876547,
+        "narHash": "sha256-dpWwv62R4LEBMc5VjYY5MN+wVsjLZ9O66y0CvRQ/IjQ=",
+        "owner": "NixOS",
+        "repo": "nixpkgs",
+        "rev": "2a1aaaa410c07b8e195e30c457cc20b83f0c60a9",
+        "type": "github"
+      },
+      "original": {
+        "owner": "NixOS",
+        "ref": "default-parameters",
+        "repo": "nixpkgs",
+        "type": "github"
+      }
+    },
+    "root": {
+      "inputs": {
+        "parameters": "parameters"
+      }
+    }
+  },
+  "root": "root",
+  "version": 7
+}
diff --git a/flake.nix b/flake.nix
index c48d6c68e583..6996bb137517 100644
--- a/flake.nix
+++ b/flake.nix
@@ -3,7 +3,9 @@
 {
   description = "A collection of packages for the Nix package manager";
 
-  outputs = { self }:
+  inputs.parameters.url = "github:NixOS/nixpkgs/default-parameters";
+
+  outputs = { self, parameters }:
     let
       jobs = import ./pkgs/top-level/release.nix {
         nixpkgs = self;
@@ -15,6 +17,8 @@
 
       forAllSystems = f: lib.genAttrs systems (system: f system);
 
+      params = parameters.lib.pkgsParameters;
+
     in
     {
       lib = lib.extend (final: prev: {
@@ -40,7 +44,17 @@
         }).nixos.manual.x86_64-linux;
       };
 
-      legacyPackages = forAllSystems (system: import ./. { inherit system; });
+      legacyPackages = forAllSystems (system:
+        let
+          systemParams =
+            if params.buildSystem == null
+            then { inherit system;  }
+            else { crossSystem = system; localSystem = params.buildSystem; };
+        in
+        import ./. (systemParams // {
+          inherit (params) config overlays;
+        })
+      );
 
       nixosModules = {
         notDetected = import ./nixos/modules/installer/scan/not-detected.nix;
