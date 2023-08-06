From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/nixosSystem: Add warnings/errors to specialArgs
Date: Sun, 06 Aug 2023 04:30:52 +0000
Message-ID: <247448.patch.f1bc019ecb0c@nixpkgs.nixlore.dev>
In-Reply-To: <247448@nixpkgs.nixlore.dev>
References: <247448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247448/commits/f1bc019ecb0c52c498ad638c371e06876c1045db
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/eval-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index 092a06b9400e..adfef1a5ea5c 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -57,6 +57,9 @@ let
   };
 
   withWarnings = x:
+    lib.throwIf (specialArgs?config) "Setting specialArgs.config is a very bad idea"
+    lib.throwIf (specialArgs?modulesPath) "Setting modulesPath is a very bad idea"
+    lib.warnIf (specialArgs?pkgs) "Setting specialArgs.pkgs is potentially dangerous. Please use nixpkgs.pkgs instead"
     lib.warnIf (evalConfigArgs?pkgs) "Passing pkgs to lib.nixosSystem is deprecated. Please set nixpkgs.pkgs instead."
     x;
 
