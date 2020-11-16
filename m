From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: cleanup eval-config
Date: Mon, 16 Nov 2020 20:57:20 +0000
Message-ID: <103994.patch.c88b1b755fe6@nixpkgs.nixlore.dev>
In-Reply-To: <103994@nixpkgs.nixlore.dev>
References: <103994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103994/commits/c88b1b755fe6441c98b281611b84e1d8cac284b4
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the double let binding, format a little bit.
---
 nixos/lib/eval-config.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index 15429a7160c5..765c0bed0490 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -27,11 +27,10 @@
 , extraModules ? let e = builtins.getEnv "NIXOS_EXTRA_MODULE_PATH";
                  in if e == "" then [] else [(import e)]
 }:
-
-let extraArgs_ = extraArgs; pkgs_ = pkgs;
-in
-
 let
+  extraArgs_ = extraArgs;
+  pkgs_ = pkgs;
+
   pkgsModule = rec {
     _file = ./eval-config.nix;
     key = _file;
@@ -51,17 +50,18 @@ let
     };
   };
 
-in rec {
-
-  # Merge the option definitions in all modules, forming the full
-  # system configuration.
-  inherit (lib.evalModules {
+  evalResult = lib.evalModules {
     inherit prefix check;
     modules = baseModules ++ extraModules ++ [ pkgsModule ] ++ modules;
     args = extraArgs;
     specialArgs =
       { modulesPath = builtins.toString ../modules; } // specialArgs;
-  }) config options _module;
+  };
+in
+rec {
+  # Merge the option definitions in all modules, forming the full
+  # system configuration.
+  inherit (evalResult) config options _module;
 
   # These are the extra arguments passed to every module.  In
   # particular, Nixpkgs is passed through the "pkgs" argument.
