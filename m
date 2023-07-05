From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] nixos/config/nix: Move extraOptions
Date: Wed, 05 Jul 2023 13:06:41 +0000
Message-ID: <241690.patch.4bbd44908c5d@nixpkgs.nixlore.dev>
In-Reply-To: <241690@nixpkgs.nixlore.dev>
References: <241690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241690/commits/4bbd44908c5d4d271daf91d71325ec5b6b2cf0c5
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix.nix               | 10 ++++++++++
 nixos/modules/services/misc/nix-daemon.nix | 10 ----------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
index 3161f1309214..8285db20faa1 100644
--- a/nixos/modules/config/nix.nix
+++ b/nixos/modules/config/nix.nix
@@ -150,6 +150,16 @@ in
         '';
       };
 
+      extraOptions = mkOption {
+        type = types.lines;
+        default = "";
+        example = ''
+          keep-outputs = true
+          keep-derivations = true
+        '';
+        description = lib.mdDoc "Additional text appended to {file}`nix.conf`.";
+      };
+
       settings = mkOption {
         type = types.submodule {
           freeformType = semanticConfType;
diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 87b8d068912b..e5afffab21da 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -360,16 +360,6 @@ in
           A system-wide flake registry.
         '';
       };
-
-      extraOptions = mkOption {
-        type = types.lines;
-        default = "";
-        example = ''
-          keep-outputs = true
-          keep-derivations = true
-        '';
-        description = lib.mdDoc "Additional text appended to {file}`nix.conf`.";
-      };
     };
   };
 
