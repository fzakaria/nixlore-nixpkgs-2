From: =?utf-8?q?Manuel_B=C3=A4renz?= <programming@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] WIP idea
Date: Wed, 16 Sep 2020 09:53:14 +0000
Message-ID: <98087.patch.d8608877e2f0@nixpkgs.nixlore.dev>
In-Reply-To: <98087@nixpkgs.nixlore.dev>
References: <98087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98087/commits/d8608877e2f04a210b31982b1dcc078d53644058
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/agda/default.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
index c053a44853cc..a3ac24bf641d 100644
--- a/pkgs/build-support/agda/default.nix
+++ b/pkgs/build-support/agda/default.nix
@@ -85,17 +85,10 @@ let
           runHook postInstall
         '';
         meta = if meta.broken or false then meta // { hydraPlatforms = lib.platforms.none; } else meta;
-
-        env = stdenv.mkDerivation {
-          name = "agda-shell-for-${pname}";
-          buildInputs = [ (withPackages buildInputs) ];
-          phases = ["installPhase"];
-          installPhase = "echo $buildInputs > $out";
-        };
       };
 in
 {
-  mkDerivation = args: stdenv.mkDerivation (args // defaults args);
+  mkDerivation = args: (lib.extends (self: super: super // { env = shellFor super; }) stdenv.mkDerivation (args // defaults args));
 
   inherit withPackages withPackages' shellFor;
 }
