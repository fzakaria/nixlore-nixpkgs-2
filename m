From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/earlyoom: add reportInterval
Date: Fri, 11 Mar 2022 11:17:26 +0000
Message-ID: <163663.patch.91c67486891e@nixpkgs.nixlore.dev>
In-Reply-To: <163663@nixpkgs.nixlore.dev>
References: <163663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163663/commits/91c67486891eb8b33ae12215501fe021a8370973
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows setting the interval for logging a memory report. Defaults to
3600 following upstream
     (https://github.com/rfjakob/earlyoom/blob/master/earlyoom.default#L5)
to avoid flooding logs.
---
 nixos/modules/services/system/earlyoom.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
index d281b9c3e5d0..ad247c4242b1 100644
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -78,10 +78,17 @@ in
       '';
     };
 
+    reportInterval = mkOption {
+      type = types.int;
+      default = 3600;
+      example = 0;
+      description = "Interval (in seconds) at which a memory report is printed (set to 0 to disable).";
+    };
+
     extraArgs = mkOption {
       type = types.listOf types.str;
       default = [];
-      example = [ "-r 60" "-g" "--prefer '(^|/)(java|chromium)$'" ];
+      example = [ "-g" "--prefer '(^|/)(java|chromium)$'" ];
       description = "Extra command-line arguments to be passed to earlyoom.";
     };
   };
@@ -112,6 +119,7 @@ in
           "${pkgs.earlyoom}/bin/earlyoom"
           "-m ${toString cfg.freeMemThreshold}"
           "-s ${toString cfg.freeSwapThreshold}"
+          "-r ${toString cfg.reportInterval}"
         ]
         ++ optional cfg.enableDebugInfo "-d"
         ++ optional cfg.enableNotifications "-n"
