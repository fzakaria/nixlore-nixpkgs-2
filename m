From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/nixosSystem: Deprecate pkgs argument
Date: Sun, 06 Aug 2023 04:30:50 +0000
Message-ID: <247448.patch.2ff50b9c96c4@nixpkgs.nixlore.dev>
In-Reply-To: <247448@nixpkgs.nixlore.dev>
References: <247448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247448/commits/2ff50b9c96c4af3775bc746b8b0cf8f7aca97bc2
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/eval-config.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index 81a5ea1750de..d00530e143a9 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -13,8 +13,7 @@ evalConfigArgs@
   #     however, removing or changing this default is too much
   #     of a breaking change. To set it modularly, pass `null`.
   system ? builtins.currentSystem
-, # !!! is this argument needed any more? The pkgs argument can
-  # be set modularly anyway.
+, # !!! Deprecated as of 23.11
   pkgs ? null
 , # !!! what do we gain by making this configurable?
   #     we can add modules that are included in specialisations, regardless
@@ -34,9 +33,6 @@ evalConfigArgs@
                  in lib.optional (e != "") (import e)
 }:
 
-let pkgs_ = pkgs;
-in
-
 let
   inherit (lib) optional;
 
@@ -58,13 +54,14 @@ let
         nixpkgs.system = lib.mkDefault system;
       })
       ++
-      (optional (pkgs_ != null) {
-        _module.args.pkgs = lib.mkForce pkgs_;
+      (optional (pkgs != null) {
+        _module.args.pkgs = lib.mkForce pkgs;
       })
     );
   };
 
   withWarnings = x:
+    lib.warnIf (evalConfigArgs?pkgs) "Passing pkgs to lib.nixosSystem is deprecated. Please set nixpkgs.pkgs instead."
     lib.warnIf (evalConfigArgs?extraArgs) "The extraArgs argument to eval-config.nix is deprecated. Please set config._module.args instead."
     lib.warnIf (evalConfigArgs?check) "The check argument to eval-config.nix is deprecated. Please set config._module.check instead."
     x;
