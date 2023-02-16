From: "one-d-wide" <one-d-wide@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/i2pd: add graceful shutdown option
Date: Thu, 16 Feb 2023 14:18:37 +0000
Message-ID: <216642.patch.c6a974761e3b@nixpkgs.nixlore.dev>
In-Reply-To: <216642@nixpkgs.nixlore.dev>
References: <216642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216642/commits/c6a974761e3b364fae50214421317d319bfe94a9
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/i2pd.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index bcf55a5377f5..c2871c0b9cf4 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -746,6 +746,11 @@ in
           Serve something on I2P network at port and delegate requests to address inPort.
         '';
       };
+
+      gracefulShutdown = mkEnableOption (lib.mdDoc ''
+        If true, i2pd will be wait for closing transit connections.
+        Enabling this option may delay system shutdown/reboot up to 10 minutes!
+      '');
     };
   };
 
@@ -774,6 +779,10 @@ in
         WorkingDirectory = homeDir;
         Restart = "on-abort";
         ExecStart = "${cfg.package}/bin/i2pd ${i2pdFlags}";
+        ## Graceful shutdown
+        KillSignal = if cfg.gracefulShutdown then "SIGINT" else "SIGTERM";
+        TimeoutStopSec = if cfg.gracefulShutdown then "10m" else "30s";
+        SendSIGKILL = true;
       };
     };
   };
