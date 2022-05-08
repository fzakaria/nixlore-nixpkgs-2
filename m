From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.mkDerivation: only set mainProgram if isExecutable
Date: Sun, 08 May 2022 21:14:36 +0000
Message-ID: <172094.patch.b1fa14b6b110@nixpkgs.nixlore.dev>
In-Reply-To: <172094@nixpkgs.nixlore.dev>
References: <172094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172094/commits/b1fa14b6b110614196ed80f0d69e362211c310db
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will prevent mainProgram from being set if we disable building
example executables for libraries. Note that this is not 100% fool proof
as e.g. buildTarget in some cases should cause mainProgram to be unset,
but it's not really possible to determine this in the same way.
---
 pkgs/development/haskell-modules/generic-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index bc43c39676c8..b18eeb1cb036 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -675,7 +675,7 @@ stdenv.mkDerivation ({
          // optionalAttrs (args ? hydraPlatforms) { inherit hydraPlatforms; }
          // optionalAttrs (args ? badPlatforms)   { inherit badPlatforms; }
          // optionalAttrs (args ? changelog)      { inherit changelog; }
-         // optionalAttrs (args ? mainProgram)    { inherit mainProgram; }
+         // optionalAttrs (args ? mainProgram && isExecutable) { inherit mainProgram; }
          ;
 
 }
