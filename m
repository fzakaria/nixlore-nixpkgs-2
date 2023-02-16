From: "one-d-wide" <one-d-wide@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/i2pd: add auto restart option
Date: Thu, 16 Feb 2023 14:18:38 +0000
Message-ID: <216642.patch.bdd4da7332f8@nixpkgs.nixlore.dev>
In-Reply-To: <216642@nixpkgs.nixlore.dev>
References: <216642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216642/commits/bdd4da7332f8831f55b90404650b4de8cb12a805
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/i2pd.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index c2871c0b9cf4..fc0f282bf9e7 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -751,6 +751,10 @@ in
         If true, i2pd will be wait for closing transit connections.
         Enabling this option may delay system shutdown/reboot up to 10 minutes!
       '');
+
+      autoRestart = mkEnableOption (lib.mdDoc ''
+        If true, i2pd will be restarted on failure (does not affect clean exit).
+      '');
     };
   };
 
@@ -777,8 +781,9 @@ in
       {
         User = "i2pd";
         WorkingDirectory = homeDir;
-        Restart = "on-abort";
         ExecStart = "${cfg.package}/bin/i2pd ${i2pdFlags}";
+        ## Auto restart
+        Restart = if cfg.autoRestart then "on-failure" else "no";
         ## Graceful shutdown
         KillSignal = if cfg.gracefulShutdown then "SIGINT" else "SIGTERM";
         TimeoutStopSec = if cfg.gracefulShutdown then "10m" else "30s";
