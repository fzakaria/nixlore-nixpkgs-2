From: "Aaron L. Zeng" <me@bcc32.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/samba: Define RequiresMountsFor as a list
Date: Fri, 21 Apr 2023 17:17:17 +0000
Message-ID: <227467.patch.25fcc63dc526@nixpkgs.nixlore.dev>
In-Reply-To: <227467@nixpkgs.nixlore.dev>
References: <227467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227467/commits/25fcc63dc526cf4be65ffd1f63c6567ada40e43a
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows NixOS configurations using this module to specify
additional RequiresMountsFor values, for example if the shared
directories are on their own mountpoints.
---
 nixos/modules/services/network-filesystems/samba.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
index 79a0d42904f8..1bf5e3e2839d 100644
--- a/nixos/modules/services/network-filesystems/samba.nix
+++ b/nixos/modules/services/network-filesystems/samba.nix
@@ -294,7 +294,7 @@ in
           Type = "notify";
         };
 
-        unitConfig.RequiresMountsFor = "/var/lib/samba";
+        unitConfig.RequiresMountsFor = [ "/var/lib/samba" ];
 
         restartTriggers = [ configFile ];
       };
@@ -336,7 +336,7 @@ in
           Type = "notify";
         };
 
-        unitConfig.RequiresMountsFor = "/var/lib/samba";
+        unitConfig.RequiresMountsFor = [ "/var/lib/samba" ];
 
         restartTriggers = [ configFile ];
       };
@@ -372,7 +372,7 @@ in
           Type = "notify";
         };
 
-        unitConfig.RequiresMountsFor = "/var/lib/samba";
+        unitConfig.RequiresMountsFor = [ "/var/lib/samba" ];
 
         restartTriggers = [ configFile ];
       };
