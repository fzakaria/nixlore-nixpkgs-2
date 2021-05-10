From: "Johan Thomsen" <jth@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/containerd: StartLimit* options must be in the unit-section
Date: Mon, 10 May 2021 11:06:30 +0000
Message-ID: <122440.patch.d440fe75db43@nixpkgs.nixlore.dev>
In-Reply-To: <122440@nixpkgs.nixlore.dev>
References: <122440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122440/commits/d440fe75db4330ed6decbca18ee9e6137663a0f4
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, raise limits to ensure reasonable startup time, now that StartLimits are actually enforced
---
 nixos/modules/virtualisation/containerd.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/containerd.nix b/nixos/modules/virtualisation/containerd.nix
index 6d6ba454bd84..b554bc6ea245 100644
--- a/nixos/modules/virtualisation/containerd.nix
+++ b/nixos/modules/virtualisation/containerd.nix
@@ -44,9 +44,7 @@ in
         KillMode = "process";
         Type = "notify";
         Restart = "always";
-        RestartSec = "5";
-        StartLimitBurst = "8";
-        StartLimitIntervalSec = "120s";
+        RestartSec = "10";
 
         # "limits" defined below are adopted from upstream: https://github.com/containerd/containerd/blob/master/containerd.service
         LimitNPROC = "infinity";
@@ -58,6 +56,10 @@ in
         StateDirectory = "containerd";
         RuntimeDirectory = "containerd";
       };
+      unitConfig = {
+        StartLimitBurst = "16";
+        StartLimitIntervalSec = "120s";
+      };
     };
   };
 }
