From: "LiGoldragon" <LiGoldragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] (fixed [byPassOfNixpkgsImpureEval missingArguments])
Date: Mon, 20 Mar 2023 09:01:50 +0000
Message-ID: <222155.patch.b4e35771a129@nixpkgs.nixlore.dev>
In-Reply-To: <222155@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155/commits/b4e35771a12955ed92c80982a1204a2013df2a94
X-GitHub-Login: LiGoldragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/flakeModule.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/flakeModule.nix b/pkgs/top-level/flakeModule.nix
index 1d2854bc83a2..2ce898803051 100644
--- a/pkgs/top-level/flakeModule.nix
+++ b/pkgs/top-level/flakeModule.nix
@@ -49,8 +49,10 @@ let
         type = mkPkgsFromArgsType;
         description = "Returns `pkgs` from `system";
         internal = true;
-        default = args@{ system, overlays ? config.nixpkgs.overlays, ... }:
-          import ./. args;
+        default = args:
+          import ./. ({
+            localSystem = { system = builtins.currentSystem; };
+          } // args);
       };
 
       allPkgsPerSystem = mkOption {
@@ -59,7 +61,7 @@ let
         internal = true;
         default =
           let
-            mkPkgsFromSystem = system: mkPkgsFromArgs { inherit system; };
+            mkPkgsFromSystem = system: config.nixpkgs.mkPkgsFromArgs { inherit system; };
           in
           lib.genAttrs lib.systems.flakeExposed config.nixpkgs.mkPkgsFromSystem;
       };
