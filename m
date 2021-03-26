From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ly: 0.2.1 -> 0.5.2.1-1
Date: Fri, 26 Mar 2021 03:11:08 +0000
Message-ID: <117646.patch.e87e9f5255fb@nixpkgs.nixlore.dev>
In-Reply-To: <117646@nixpkgs.nixlore.dev>
References: <117646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117646/commits/e87e9f5255fb2649490bc79f4dd2327f9a0716be
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply suggestions from code review

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>

Update pkgs/applications/display-managers/ly/default.nix

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>

Update pkgs/applications/display-managers/ly/default.nix

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../display-managers/ly/default.nix           | 27 ++++++++++++-------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/display-managers/ly/default.nix b/pkgs/applications/display-managers/ly/default.nix
index d36c54189326..cf7d0ffda354 100644
--- a/pkgs/applications/display-managers/ly/default.nix
+++ b/pkgs/applications/display-managers/ly/default.nix
@@ -1,20 +1,27 @@
-{ stdenv, lib, fetchFromGitHub, linux-pam }:
+{ stdenv, lib, fetchFromGitHub, linux-pam, git, libxcb, ncurses }:
+
+# This package is intended to be reworked, it is temporarily using a fork since
+# the original developer used a non-standard method of specifying .gitmodules.
+# https://github.com/nullgemm/ly/pull/279
 
 stdenv.mkDerivation rec {
   pname = "ly";
-  version = "0.2.1";
+  version = "unstable-2021-03-25";
+
+  hardeningDisable = [ "all" ];
+
+  nativeBuildInputs = [ git ];
+
+  buildInputs = [ libxcb linux-pam ncurses ];
 
   src = fetchFromGitHub {
-    owner = "cylgom";
+    owner = "matthewcroughan";
     repo = "ly";
-    rev = version;
-    sha256 = "16gjcrd4a6i4x8q8iwlgdildm7cpdsja8z22pf2izdm6rwfki97d";
+    rev = "850c7b1112c44f4b0e9c0837d8b3d0c7fe02821f";
+    sha256 = "sha256-XLVfKnxr5GKMN6pRTOIaKW6KMH6hzW8KwboEFtuOkY0=";
     fetchSubmodules = true;
   };
 
-  buildInputs = [ linux-pam ];
-  makeFlags = [ "FLAGS=-Wno-error" ];
-
   installPhase = ''
     mkdir -p $out/bin
     cp bin/ly $out/bin
@@ -23,7 +30,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "TUI display manager";
     license = licenses.wtfpl;
-    homepage = "https://github.com/cylgom/ly";
-    maintainers = [ maintainers.spacekookie ];
+    homepage = "https://github.com/nullgemm/ly";
+    maintainers = with maintainers; [ matthewcroughan nixinator ];
   };
 }
