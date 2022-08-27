From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r-modules: update misleading checkPhase
Date: Sat, 27 Aug 2022 18:35:10 +0000
Message-ID: <188522.patch.0a8b56b7b3b5@nixpkgs.nixlore.dev>
In-Reply-To: <188522@nixpkgs.nixlore.dev>
References: <188522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188522/commits/0a8b56b7b3b5e9240da9fd2897cd5840b99370f4
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes 98575.  It still remains to define a default `checkPhase` such that `doCheck = true` will work.
---
 pkgs/development/r-modules/generic-builder.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
index beb669d9893f..0fd7a6af396b 100644
--- a/pkgs/development/r-modules/generic-builder.nix
+++ b/pkgs/development/r-modules/generic-builder.nix
@@ -48,9 +48,8 @@ stdenv.mkDerivation ({
     fi
   '';
 
-  checkPhase = ''
-    # noop since R CMD INSTALL tests packages
-  '';
+  doCheck = false;
+
 } // attrs // {
   name = "r-" + name;
 })
