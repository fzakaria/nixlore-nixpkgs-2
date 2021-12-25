From: "Romanos Skiadas" <rom.skiad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/earlyoom: expose prefer/avoid flags
Date: Sat, 25 Dec 2021 13:13:37 +0000
Message-ID: <152088.patch.4a78b78d48d2@nixpkgs.nixlore.dev>
In-Reply-To: <152088@nixpkgs.nixlore.dev>
References: <152088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152088/commits/4a78b78d48d22bc6feeea5273026af0ddccb2a5e
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/earlyoom.nix | 26 +++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
index 254808be89de..e312bd262291 100644
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -84,6 +84,26 @@ in
           See <link xlink:href="https://github.com/rfjakob/earlyoom#notifications">README</link> for details.
         '';
       };
+
+      avoid = mkOption {
+        type = with types; nullOr str;
+        default = null;
+        description = ''
+          Regex of processes to avoid killing.
+
+          See <link xlink:href="https://github.com/rfjakob/earlyoom#preferred-processes">README</link> for details.
+        '';
+      };
+
+      prefer = mkOption {
+        type = with types; nullOr str;
+        default = null;
+        description = ''
+          Regex of processes to prefer killing.
+
+          See <link xlink:href="https://github.com/rfjakob/earlyoom#preferred-processes">README</link> for details.
+        '';
+      };
     };
   };
 
@@ -120,7 +140,11 @@ in
           ${optionalString ecfg.useKernelOOMKiller "-k"} \
           ${optionalString ecfg.ignoreOOMScoreAdjust "-i"} \
           ${optionalString ecfg.enableDebugInfo "-d"} \
-          ${optionalString ecfg.enableNotifications "-n"}
+          ${optionalString ecfg.enableNotifications "-n"} \
+          ${optionalString (ecfg.avoid != null)
+            "--avoid ${escapeShellArg ecfg.avoid}"} \
+          ${optionalString (ecfg.prefer != null)
+            "--prefer ${escapeShellArg ecfg.prefer}"}
         '';
       };
     };
