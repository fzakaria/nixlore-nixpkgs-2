From: "papojari" <papojari-git.ovoid@aleeas.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_kabeljau:_1.1.0_=E2=86=92_1.2.0?=
Date: Wed, 27 Apr 2022 17:32:57 +0000
Message-ID: <170652.patch.de723476272b@nixpkgs.nixlore.dev>
In-Reply-To: <170652@nixpkgs.nixlore.dev>
References: <170652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170652/commits/de723476272beeaebb44d82ca33699d317301783
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/games/kabeljau/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/games/kabeljau/default.nix b/pkgs/games/kabeljau/default.nix
index e4f77df3dfe8..b277966f31db 100644
--- a/pkgs/games/kabeljau/default.nix
+++ b/pkgs/games/kabeljau/default.nix
@@ -1,27 +1,29 @@
-{ stdenvNoCC, lib, fetchFromGitea, bash, dialog, makeWrapper }:
+{ stdenvNoCC, lib, fetchFromGitea, just, inkscape, makeWrapper, bash, dialog }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "kabeljau";
-  version = "1.0.1";
+  version = "1.2.0";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "papojari";
     repo = "kabeljau";
     rev = "v${version}";
-    sha256 = "sha256-LOvr5fgSUTXnYhbVmynCCjo0W098jKWQnFULtIprE3M=";
+    sha256 = "sha256-RedVItgfr6vgqXHA3bOiHXDpfGuHI+sX4jCHL9G5jYk=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  # Inkscape is needed in a just recipe where it is used to export the SVG icon to several different sized PNGs.
+  nativeBuildInputs = [ just inkscape makeWrapper ];
   postPatch = ''
     patchShebangs --host ${pname}
+    substituteInPlace ./justfile \
+      --replace " /bin" " $out/bin" \
+      --replace " /usr" " $out"
   '';
-
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
-    cp ${pname}.sh $out/bin/${pname}
+    just install
     wrapProgram $out/bin/${pname} --suffix PATH : ${
       lib.makeBinPath [ dialog ]
     }
