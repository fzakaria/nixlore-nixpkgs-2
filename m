From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] undervolt: allow strings in options again
Date: Sat, 27 Jun 2020 18:26:40 +0000
Message-ID: <91680.patch.c045d7e9dd76@nixpkgs.nixlore.dev>
In-Reply-To: <91680@nixpkgs.nixlore.dev>
References: <91680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91680/commits/c045d7e9dd76baf209bb4f45378620f55116a557
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/90144 changed the undervolt config
options' types to ints which broke backwards compatibility with older configs
where strings were required

This lets you use ints or strings, whichever you prefer
---
 nixos/modules/services/hardware/undervolt.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
index da627af73bc6..b05de8da99bd 100644
--- a/nixos/modules/services/hardware/undervolt.nix
+++ b/nixos/modules/services/hardware/undervolt.nix
@@ -46,7 +46,7 @@ in
     };
 
     coreOffset = mkOption {
-      type = types.nullOr types.int;
+      type = with types; nullOr (oneOf [ int str ]);
       default = null;
       description = ''
         The amount of voltage in mV to offset the CPU cores by.
@@ -54,7 +54,7 @@ in
     };
 
     gpuOffset = mkOption {
-      type = types.nullOr types.int;
+      type = with types; nullOr (oneOf [ int str ]);
       default = null;
       description = ''
         The amount of voltage in mV to offset the GPU by.
@@ -62,7 +62,7 @@ in
     };
 
     uncoreOffset = mkOption {
-      type = types.nullOr types.int;
+      type = with types; nullOr (oneOf [ int str ]);
       default = null;
       description = ''
         The amount of voltage in mV to offset uncore by.
@@ -70,7 +70,7 @@ in
     };
 
     analogioOffset = mkOption {
-      type = types.nullOr types.int;
+      type = with types; nullOr (oneOf [ int str ]);
       default = null;
       description = ''
         The amount of voltage in mV to offset analogio by.
@@ -78,7 +78,7 @@ in
     };
 
     temp = mkOption {
-      type = types.nullOr types.int;
+      type = with types; nullOr (oneOf [ int str ]);
       default = null;
       description = ''
         The temperature target in Celsius degrees.
@@ -86,7 +86,7 @@ in
     };
 
     tempAc = mkOption {
-      type = types.nullOr types.int;
+      type = with types; nullOr (oneOf [ int str ]);
       default = null;
       description = ''
         The temperature target on AC power in Celsius degrees.
@@ -94,7 +94,7 @@ in
     };
 
     tempBat = mkOption {
-      type = types.nullOr types.int;
+      type = with types; nullOr (oneOf [ int str ]);
       default = null;
       description = ''
         The temperature target on battery power in Celsius degrees.
