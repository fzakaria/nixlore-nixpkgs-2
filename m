From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] systemd.services.*.startLimitBurst: minimal backport
Date: Fri, 19 Feb 2021 14:09:41 +0000
Message-ID: <113686.patch.070c5f8c3429@nixpkgs.nixlore.dev>
In-Reply-To: <113686@nixpkgs.nixlore.dev>
References: <113686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113686/commits/070c5f8c342961a74867dd98497eebf6f5d59bbe
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a backport of the new option introduced in

    https://github.com/NixOS/nixpkgs/pull/97512

except without the changes to existing services and deprecation
warning.

It is not a full backport because

> that [ServiceConfig] setting is deprecated and now undocumented
> for the service section by systemd upstream, but still effective
> and somewhat buggy there

and do not know how many users rely on the old (buggy) behavior.

This commit should not rule out a full backport.
---
 nixos/modules/system/boot/systemd-unit-options.nix | 9 +++++++++
 nixos/modules/system/boot/systemd.nix              | 2 ++
 2 files changed, 11 insertions(+)

diff --git a/nixos/modules/system/boot/systemd-unit-options.nix b/nixos/modules/system/boot/systemd-unit-options.nix
index 5addc6f9ca44..faf1e60a42c2 100644
--- a/nixos/modules/system/boot/systemd-unit-options.nix
+++ b/nixos/modules/system/boot/systemd-unit-options.nix
@@ -219,6 +219,15 @@ in rec {
        '';
     };
 
+    startLimitBurst = mkOption {
+       type = types.int;
+       description = ''
+         Configure unit start rate limiting. Units which are started
+         more than startLimitBurst times within an interval time
+         interval are not permitted to start any more.
+       '';
+    };
+
   };
 
 
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 74d6957678f5..a8ff5614862b 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -243,6 +243,8 @@ let
           OnFailure = toString config.onFailure; }
         // optionalAttrs (options.startLimitIntervalSec.isDefined) {
           StartLimitIntervalSec = toString config.startLimitIntervalSec;
+        } // optionalAttrs (options.startLimitBurst.isDefined) {
+          StartLimitBurst = toString config.startLimitBurst;
         };
     };
   };
