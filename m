From: "Enno Lohmeier" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/printing: fix extraConf configuration option
Date: Wed, 15 Jul 2020 10:00:13 +0000
Message-ID: <93171.patch.25b09f82f3c8@nixpkgs.nixlore.dev>
In-Reply-To: <93171@nixpkgs.nixlore.dev>
References: <93171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93171/commits/25b09f82f3c8ef74bfa7d2e9eecf22e88017a12e
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/printing/cupsd.nix | 85 +++++++++++------------
 1 file changed, 41 insertions(+), 44 deletions(-)

diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
index e67badfcd29e..9481b9386392 100644
--- a/nixos/modules/services/printing/cupsd.nix
+++ b/nixos/modules/services/printing/cupsd.nix
@@ -86,6 +86,47 @@ let
 
     LogLevel ${cfg.logLevel}
 
+    DefaultAuthType Basic
+
+    <Location />
+      Order allow,deny
+      ${cfg.allowFrom}
+    </Location>
+
+    <Location /admin>
+      Order allow,deny
+      ${cfg.allowFrom}
+    </Location>
+
+    <Location /admin/conf>
+      AuthType Basic
+      Require user @SYSTEM
+      Order allow,deny
+      ${cfg.allowFrom}
+    </Location>
+
+    <Policy default>
+      <Limit Send-Document Send-URI Hold-Job Release-Job Restart-Job Purge-Jobs Set-Job-Attributes Create-Job-Subscription Renew-Subscription Cancel-Subscription Get-Notifications Reprocess-Job Cancel-Current-Job Suspend-Current-Job Resume-Job CUPS-Move-Job>
+        Require user @OWNER @SYSTEM
+        Order deny,allow
+      </Limit>
+
+      <Limit Pause-Printer Resume-Printer Set-Printer-Attributes Enable-Printer Disable-Printer Pause-Printer-After-Current-Job Hold-New-Jobs Release-Held-New-Jobs Deactivate-Printer Activate-Printer Restart-Printer Shutdown-Printer Startup-Printer Promote-Job Schedule-Job-After CUPS-Add-Printer CUPS-Delete-Printer CUPS-Add-Class CUPS-Delete-Class CUPS-Accept-Jobs CUPS-Reject-Jobs CUPS-Set-Default>
+        AuthType Basic
+        Require user @SYSTEM
+        Order deny,allow
+      </Limit>
+
+      <Limit Cancel-Job CUPS-Authenticate-Job>
+        Require user @OWNER @SYSTEM
+        Order deny,allow
+      </Limit>
+
+      <Limit All>
+        Order deny,allow
+      </Limit>
+    </Policy>
+
     ${cfg.extraConf}
   '';
 
@@ -407,50 +448,6 @@ in
         restartTriggers = [ browsedFile ];
       };
 
-    services.printing.extraConf =
-      ''
-        DefaultAuthType Basic
-
-        <Location />
-          Order allow,deny
-          ${cfg.allowFrom}
-        </Location>
-
-        <Location /admin>
-          Order allow,deny
-          ${cfg.allowFrom}
-        </Location>
-
-        <Location /admin/conf>
-          AuthType Basic
-          Require user @SYSTEM
-          Order allow,deny
-          ${cfg.allowFrom}
-        </Location>
-
-        <Policy default>
-          <Limit Send-Document Send-URI Hold-Job Release-Job Restart-Job Purge-Jobs Set-Job-Attributes Create-Job-Subscription Renew-Subscription Cancel-Subscription Get-Notifications Reprocess-Job Cancel-Current-Job Suspend-Current-Job Resume-Job CUPS-Move-Job>
-            Require user @OWNER @SYSTEM
-            Order deny,allow
-          </Limit>
-
-          <Limit Pause-Printer Resume-Printer Set-Printer-Attributes Enable-Printer Disable-Printer Pause-Printer-After-Current-Job Hold-New-Jobs Release-Held-New-Jobs Deactivate-Printer Activate-Printer Restart-Printer Shutdown-Printer Startup-Printer Promote-Job Schedule-Job-After CUPS-Add-Printer CUPS-Delete-Printer CUPS-Add-Class CUPS-Delete-Class CUPS-Accept-Jobs CUPS-Reject-Jobs CUPS-Set-Default>
-            AuthType Basic
-            Require user @SYSTEM
-            Order deny,allow
-          </Limit>
-
-          <Limit Cancel-Job CUPS-Authenticate-Job>
-            Require user @OWNER @SYSTEM
-            Order deny,allow
-          </Limit>
-
-          <Limit All>
-            Order deny,allow
-          </Limit>
-        </Policy>
-      '';
-
     security.pam.services.cups = {};
 
   };
