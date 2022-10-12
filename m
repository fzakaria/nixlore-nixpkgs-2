From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] example fix
Date: Wed, 12 Oct 2022 20:55:40 +0000
Message-ID: <195721.patch.6f3574f6f734@nixpkgs.nixlore.dev>
In-Reply-To: <195721@nixpkgs.nixlore.dev>
References: <195721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195721/commits/6f3574f6f73468ba15527d011561ab8a22d5267f
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tk/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
index fd4f3dea3750..d710f76d5cd7 100644
--- a/pkgs/development/libraries/tk/generic.nix
+++ b/pkgs/development/libraries/tk/generic.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, src, pkg-config, tcl, libXft, patches ? []
+{ stdenv, lib, src, pkg-config, tcl, xorg, patches ? []
 , enableAqua ? stdenv.isDarwin, darwin
 , ... }:
 
@@ -40,7 +40,7 @@ tcl.mkTclDerivation {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = lib.optional enableAqua (with darwin.apple_sdk.frameworks; [ Cocoa ]);
 
-  propagatedBuildInputs = [ libXft ];
+  propagatedBuildInputs = [ xorg.libXft ];
 
   enableParallelBuilding = true;
 
