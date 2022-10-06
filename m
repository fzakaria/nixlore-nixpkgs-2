From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake.nix: Improve nixosModules.notDetected error location reporting
Date: Thu, 06 Oct 2022 15:04:11 +0000
Message-ID: <194763.patch.33c8c0fb00c5@nixpkgs.nixlore.dev>
In-Reply-To: <194763@nixpkgs.nixlore.dev>
References: <194763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194763/commits/33c8c0fb00c5a5ca6a13cd0e61c43175ad73d21d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is mostly equivalent, but `import` was hiding the location
from the module system, breaking error location reporting and
breaking `disabledModules` support for this module (unlikely).
---
 flake.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/flake.nix b/flake.nix
index 67ecfc6eb084..3cac2798d35f 100644
--- a/flake.nix
+++ b/flake.nix
@@ -48,7 +48,7 @@
       legacyPackages = forAllSystems (system: import ./. { inherit system; });
 
       nixosModules = {
-        notDetected = import ./nixos/modules/installer/scan/not-detected.nix;
+        notDetected = ./nixos/modules/installer/scan/not-detected.nix;
       };
     };
 }
