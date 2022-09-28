From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.nixos.runTest: Return the test itself
Date: Wed, 28 Sep 2022 16:35:41 +0000
Message-ID: <193361.patch.12b3066aae46@nixpkgs.nixlore.dev>
In-Reply-To: <193361@nixpkgs.nixlore.dev>
References: <193361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193361/commits/12b3066aae46a8ccc3d21f54f668a3f4be344332
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(NB: the lib in the flake)

Correcting a mistake I made when removing the test matrix code
from https://github.com/NixOS/nixpkgs/pull/191540
---
 nixos/lib/testing/call-test.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/testing/call-test.nix b/nixos/lib/testing/call-test.nix
index 3e137e78cd47..e3716bf163aa 100644
--- a/nixos/lib/testing/call-test.nix
+++ b/nixos/lib/testing/call-test.nix
@@ -10,7 +10,7 @@ in
     };
     result = mkOption {
       internal = true;
-      default = config;
+      default = config.test;
     };
   };
 }
