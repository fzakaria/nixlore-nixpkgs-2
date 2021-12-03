From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/33] nixos: Move system.name logic to network-interfaces.nix
Date: Fri, 03 Dec 2021 16:06:36 +0000
Message-ID: <148456.patch.c8da2d49cffd@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456/commits/c8da2d49cffd9ba004f095afe12a8b8df30cc195
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/top-level.nix | 11 +++++++----
 nixos/modules/tasks/network-interfaces.nix    |  6 ++++++
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 5d787335bd8d..bb88be635169 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -151,10 +151,7 @@ in
 
     system.name = mkOption {
       type = types.str;
-      default =
-        if config.networking.hostName == ""
-        then "unnamed"
-        else config.networking.hostName;
+      # when using full NixOS or importing the network-interfaces.nix module.
       defaultText = literalExpression ''
         if config.networking.hostName == ""
         then "unnamed"
@@ -182,6 +179,12 @@ in
 
     system.build.toplevel = system;
 
+    # Traditionally, the option default contained the logic for taking this from
+    # the network.hostName option, which is expected to define it at
+    # mkOptionDefault priority. However, we'd also like to have a default when
+    # network.hostName is not imported.
+    system.name = mkOverride ((mkOptionDefault {}).priority + 100) "unnamed";
+
   };
 
 }
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 49901cda848d..9e8af022d420 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -1222,6 +1222,12 @@ in
         }
       ];
 
+    system.name = lib.mkOptionDefault (
+      if config.networking.hostName == ""
+      then "unnamed"
+      else config.networking.hostName
+    );
+
     boot.kernelModules = [ ]
       ++ optional hasVirtuals "tun"
       ++ optional hasSits "sit"
