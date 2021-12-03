From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/33] nixos/users-groups.nix: Make independent
Date: Fri, 03 Dec 2021 16:06:38 +0000
Message-ID: <148456.patch.dc2b3962c3de@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456/commits/dc2b3962c3de7d8f264d5a8b583f74c7dce3359a
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix | 15 +++++++++++++++
 nixos/modules/programs/shadow.nix     | 12 ------------
 2 files changed, 15 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index a34d28143418..5cc5e30159ae 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -442,12 +442,27 @@ in {
       (cfg: if cfg.security.initialRootPassword == "!"
             then null
             else cfg.security.initialRootPassword))
+    ../misc/ids.nix
+    ../misc/extra-arguments.nix
   ];
 
   ###### interface
 
   options = {
 
+    users.defaultUserShell = lib.mkOption {
+      description = ''
+        This option defines the default shell assigned to user
+        accounts. This can be either a full system path or a shell package.
+
+        This must not be a store path, since the path is
+        used outside the store (in particular in /etc/passwd).
+      '';
+      example = literalExpression "pkgs.zsh";
+      type = types.either types.path types.shellPackage;
+      default = "/bin/false";
+    };
+
     users.mutableUsers = mkOption {
       type = types.bool;
       default = true;
diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
index 963cd8853dbb..2dff92d6b06a 100644
--- a/nixos/modules/programs/shadow.nix
+++ b/nixos/modules/programs/shadow.nix
@@ -58,18 +58,6 @@ in
 
   options = {
 
-    users.defaultUserShell = lib.mkOption {
-      description = ''
-        This option defines the default shell assigned to user
-        accounts. This can be either a full system path or a shell package.
-
-        This must not be a store path, since the path is
-        used outside the store (in particular in /etc/passwd).
-      '';
-      example = literalExpression "pkgs.zsh";
-      type = types.either types.path types.shellPackage;
-    };
-
   };
 
 
