From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/33] nixos: Add system.activation.externalActivationScript
Date: Fri, 03 Dec 2021 16:06:46 +0000
Message-ID: <148456.patch.7c0c2e2842d1@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456/commits/7c0c2e2842d1b7929ddca6bd8a3b015f58475da7
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/activation/activation-script.nix   | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 1ff2ccb8aa37..7c53d5f87164 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -137,6 +137,23 @@ in
       };
     };
 
+    system.activation.externalActivationScript = mkOption {
+      description = ''
+        Activation script for systems that are not managed by users of the system.
+
+        In this scenario, the activation script does not need to be part of the
+        "top-level" system store path.
+
+        In the case of an image, this allows activation-only dependencies to
+        be omitted from the runtime dependencies.
+
+        In case of a mutable system, it may allow a few dependencies to be
+        to be garbage collected after activation.
+      '';
+      type = types.package;
+      readOnly = true;
+    };
+
     system.dryActivationScript = mkOption {
       description = "The shell script that is to be run when dry-activating a system.";
       readOnly = true;
@@ -238,6 +255,14 @@ in
         rmdir --ignore-fail-on-non-empty /usr/bin /usr
       '';
 
+    system.activation.externalActivationScript =
+      pkgs.writeScript "activate" (
+        lib.strings.replaceStrings
+          ["@out@"]
+          ["${config.system.build.toplevel}"]
+          config.system.activationScripts.script
+      );
+
   };
 
 }
