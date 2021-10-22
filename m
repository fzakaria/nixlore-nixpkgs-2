From: "Daniel Thwaites" <danthwaites30@btinternet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: add an option for ExecCondition
Date: Fri, 22 Oct 2021 21:41:51 +0000
Message-ID: <142606.patch.2438bd9f6b9f@nixpkgs.nixlore.dev>
In-Reply-To: <142606@nixpkgs.nixlore.dev>
References: <142606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142606/commits/2438bd9f6b9f273ab9c1ea60a25bfb8165db1f02
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other Exec* options in SystemD already have NixOS equivalents, so it
makes sense to add this one for consistency.
ExecCondition is like an ExecStartPre and condition check hybrid.
---
 nixos/modules/system/boot/systemd-unit-options.nix | 8 ++++++++
 nixos/modules/system/boot/systemd.nix              | 4 ++++
 2 files changed, 12 insertions(+)

diff --git a/nixos/modules/system/boot/systemd-unit-options.nix b/nixos/modules/system/boot/systemd-unit-options.nix
index 4154389b2ce5..50f15304a5f2 100644
--- a/nixos/modules/system/boot/systemd-unit-options.nix
+++ b/nixos/modules/system/boot/systemd-unit-options.nix
@@ -321,6 +321,14 @@ in rec {
       '';
     };
 
+    condition = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Shell commands executed to determine whether the service will start.
+      '';
+    };
+
     restartIfChanged = mkOption {
       type = types.bool;
       default = true;
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 93ea77d1ee72..d5dcfe3f05c7 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -270,6 +270,10 @@ let
             ];
           environment.PATH = "${makeBinPath config.path}:${makeSearchPathOutput "bin" "sbin" config.path}";
         }
+        (mkIf (config.condition != "")
+          { serviceConfig.ExecCondition =
+              [ (makeJobScript "${name}-condition" config.condition) ];
+          })
         (mkIf (config.preStart != "")
           { serviceConfig.ExecStartPre =
               [ (makeJobScript "${name}-pre-start" config.preStart) ];
