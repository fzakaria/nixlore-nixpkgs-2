From: "Sean Buckley" <sean.bck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] NixOS/nix.gc: Add optional randomized delay
Date: Fri, 18 Sep 2020 02:04:07 +0000
Message-ID: <98192.patch.3ff6706043e6@nixpkgs.nixlore.dev>
In-Reply-To: <98192@nixpkgs.nixlore.dev>
References: <98192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98192/commits/3ff6706043e6c1d890b0321e843cae0e706c0222
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-gc.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
index 12bed05757ad..0da76d7ac253 100644
--- a/nixos/modules/services/misc/nix-gc.nix
+++ b/nixos/modules/services/misc/nix-gc.nix
@@ -41,6 +41,19 @@ in
         '';
       };
 
+      randomizedDelaySec = mkOption {
+        default = "0";
+        type = types.str;
+        example = "45min";
+        description = ''
+          Add a randomized delay before each garbage collection.
+          The delay will be chosen between zero and this value.
+          This value must be a time span in the format specified by
+          <citerefentry><refentrytitle>systemd.time</refentrytitle>
+          <manvolnum>7</manvolnum></citerefentry>
+        '';
+      };
+
     };
 
   };
@@ -56,6 +69,9 @@ in
         startAt = optional cfg.automatic cfg.dates;
       };
 
+    systemd.timers.nix-gc.timerConfig.RandomizedDelaySec =
+      cfg.randomizedDelaySec;
+
   };
 
 }
