From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add gzip to inputs, remove pbzx as it is unused
Date: Wed, 06 Apr 2022 07:01:19 +0000
Message-ID: <167488.patch.400735d414e5@nixpkgs.nixlore.dev>
In-Reply-To: <167488@nixpkgs.nixlore.dev>
References: <167488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167488/commits/400735d414e56ab4abb3acee84713efa40e3c0d8
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/dockutil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/dockutil/default.nix b/pkgs/os-specific/darwin/dockutil/default.nix
index a2de9ea56260..3f52258612d0 100644
--- a/pkgs/os-specific/darwin/dockutil/default.nix
+++ b/pkgs/os-specific/darwin/dockutil/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, xar, cpio, pbzx }:
+{ lib, stdenv, fetchurl, xar, cpio, gzip }:
 
 stdenv.mkDerivation rec {
   pname = "dockutil";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
 
-  nativeBuildInputs = [ xar cpio ];
+  nativeBuildInputs = [ xar cpio gzip ];
 
   unpackPhase = ''
     xar -x -f $src
