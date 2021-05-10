From: "Andrew Brooks" <andrewgrantbrooks@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/34] tcl: combine inherit expressions
Date: Mon, 10 May 2021 17:15:00 +0000
Message-ID: <122472.patch.ca4b34f09eb1@nixpkgs.nixlore.dev>
In-Reply-To: <122472@nixpkgs.nixlore.dev>
References: <122472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122472/commits/ca4b34f09eb11f853ab0194bd1f6300a5ee5e4ee
X-GitHub-Login: agbrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/interpreters/tcl/generic.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index 4c144699fc8f..23a7c1eb1171 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -9,9 +9,7 @@ let
   baseInterp =
     stdenv.mkDerivation {
       pname = "tcl";
-      inherit version;
-
-      inherit src;
+      inherit version src;
 
       outputs = [ "out" "man" ];
 
