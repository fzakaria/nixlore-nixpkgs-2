From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xlayoutdisplay: check target is gtest
Date: Mon, 31 Jan 2022 20:05:35 +0000
Message-ID: <157579.patch.88a6b6bd0f81@nixpkgs.nixlore.dev>
In-Reply-To: <157579@nixpkgs.nixlore.dev>
References: <157579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157579/commits/88a6b6bd0f8177fd84ebc6dcb0ca629bcd3d7a1b
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and build in parallel
---
 pkgs/tools/X11/xlayoutdisplay/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/xlayoutdisplay/default.nix b/pkgs/tools/X11/xlayoutdisplay/default.nix
index 4c49eeadec3c..590d71b8f4a3 100644
--- a/pkgs/tools/X11/xlayoutdisplay/default.nix
+++ b/pkgs/tools/X11/xlayoutdisplay/default.nix
@@ -15,13 +15,15 @@ stdenv.mkDerivation rec {
   checkInputs = [ gtest ];
 
   doCheck = true;
+  checkTarget = "gtest";
 
   # Fixup reference to hardcoded boost path, dynamically link as seems fine and we don't have static for this
   postPatch = ''
     substituteInPlace config.mk --replace '/usr/lib/libboost_program_options.a' '-lboost_program_options'
   '';
 
-  makeFlags = [ "DESTDIR=/" "PREFIX=${placeholder "out"}" ];
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+  enableParallelBuilding = true;
 
   meta = with lib; {
     description = "Detects and arranges linux display outputs, using XRandR for detection and xrandr for arrangement";
