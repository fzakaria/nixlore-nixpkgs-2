From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] clipbuzz: use zigHook
Date: Mon, 10 Jul 2023 02:15:57 +0000
Message-ID: <242565.patch.ec4fbc268ed3@nixpkgs.nixlore.dev>
In-Reply-To: <242565@nixpkgs.nixlore.dev>
References: <242565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242565/commits/ec4fbc268ed3cea31d3f36784694b5e162399f64
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, a cosmetic refactor:

- Reorder parameter listing
- Use rec-less, overlay-style overridable recursive attributes (in effect since
NixOS#119942);
- Remove nested with (according to
https://nix.dev/recipes/best-practices#with-scopes)
---
 pkgs/tools/misc/clipbuzz/default.nix | 38 +++++++++++++++-------------
 1 file changed, 20 insertions(+), 18 deletions(-)

diff --git a/pkgs/tools/misc/clipbuzz/default.nix b/pkgs/tools/misc/clipbuzz/default.nix
index aaa37ad7c18f..9d901f90a205 100644
--- a/pkgs/tools/misc/clipbuzz/default.nix
+++ b/pkgs/tools/misc/clipbuzz/default.nix
@@ -1,31 +1,33 @@
-{ stdenv, lib, fetchFromSourcehut, zig, libX11, libXfixes }:
+{ lib
+, stdenv
+, fetchFromSourcehut
+, libX11
+, libXfixes
+, zigHook
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "clipbuzz";
   version = "2.0.0";
 
   src = fetchFromSourcehut {
     owner = "~cnx";
-    repo = pname;
-    rev = version;
-    sha256 = "1qn98bwp7v7blw4v0g4pckgxrky5ggvq9m0kck2kqw8jg9jc15jp";
+    repo = "clipbuzz";
+    rev = finalAttrs.version;
+    hash = "sha256-V5bAZHoScTzFZBPUhPd7xc/c32SXPLAJp+vsc/lCyeI=";
   };
 
-  nativeBuildInputs = [ zig ];
-  buildInputs = [ libX11 libXfixes ];
+  nativeBuildInputs = [ zigHook ];
 
-  preBuild = ''
-    export HOME=$TMPDIR
-  '';
+  buildInputs = [
+    libX11
+    libXfixes
+  ];
 
-  installPhase = ''
-    zig build -Drelease-safe -Dcpu=baseline --prefix $out install
-  '';
-
-  meta = with lib; {
+  meta =  {
     description = "Buzz on new X11 clipboard events";
     homepage = "https://git.sr.ht/~cnx/clipbuzz";
-    license = licenses.unlicense;
-    maintainers = [ maintainers.McSinyx ];
+    license = lib.licenses.unlicense;
+    maintainers = [ lib.maintainers.McSinyx ];
   };
-}
+})
