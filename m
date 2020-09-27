From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gama: 2.09 -> 2.10
Date: Sun, 27 Sep 2020 12:26:05 +0000
Message-ID: <98941.patch.b17a97e68fc4@nixpkgs.nixlore.dev>
In-Reply-To: <98941@nixpkgs.nixlore.dev>
References: <98941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98941/commits/b17a97e68fc43e4c6c16c1807e8966d0dca03f46
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://lists.gnu.org/archive/html/info-gnu/2020-09/msg00008.html
for release announcement.
---
 pkgs/applications/science/geometry/gama/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/geometry/gama/default.nix b/pkgs/applications/science/geometry/gama/default.nix
index fe606125c552..25818dcf6252 100644
--- a/pkgs/applications/science/geometry/gama/default.nix
+++ b/pkgs/applications/science/geometry/gama/default.nix
@@ -1,18 +1,18 @@
-{ stdenv, fetchurl, lib, expat, octave, libxml2, texinfo }:
+{ stdenv, fetchurl, lib, expat, octave, libxml2, texinfo, zip }:
 stdenv.mkDerivation rec {
   pname = "gama";
-  version = "2.09";
+  version = "2.10";
 
   src = fetchurl {
     url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "0c1b28frl6109arj09v4zr1xs859krn8871mkvis517g5pb55dc9";
+    sha256 = "14im3ahh849rildvs4qsk009jywf9w84vcmh7w44ajmlwcw7xiys";
   };
 
   buildInputs = [ expat ];
 
   nativeBuildInputs = [ texinfo ];
 
-  checkInputs = [ octave libxml2 ];
+  checkInputs = [ octave libxml2 zip ];
   doCheck = true;
 
   meta = with lib ; {
