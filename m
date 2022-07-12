From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] lib/modules: Add _module.specialArgs
Date: Tue, 12 Jul 2022 12:37:35 +0000
Message-ID: <181222.patch.bf5b75864dbc@nixpkgs.nixlore.dev>
In-Reply-To: <181222@nixpkgs.nixlore.dev>
References: <181222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181222/commits/bf5b75864dbce1e072ac1c1816f6bda97c096e46
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/lib/modules.nix b/lib/modules.nix
index 1e48f5440798..7f1646e9b8bc 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -266,6 +266,15 @@ rec {
               turned off.
             '';
           };
+
+          _module.specialArgs = mkOption {
+            readOnly = true;
+            internal = true;
+            description = ''
+              Externally provided module arguments that can't be modified from
+              within a configuration, but can be used in module imports.
+            '';
+          };
         };
 
         config = {
@@ -273,6 +282,7 @@ rec {
             inherit extendModules;
             moduleType = type;
           };
+          _module.specialArgs = specialArgs;
         };
       };
 
