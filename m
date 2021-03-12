From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mcfgthreads: 9570e5ca -> 10y2x3x6
Date: Fri, 12 Mar 2021 15:55:16 +0000
Message-ID: <116069.patch.bc1f7c5d7f96@nixpkgs.nixlore.dev>
In-Reply-To: <116069@nixpkgs.nixlore.dev>
References: <116069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116069/commits/bc1f7c5d7f9660d8198760196ae6ac65bd3539e6
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest version non longer has `-Werror` (at our request; thanks!) so
we no longer need to patch it out.
---
 pkgs/os-specific/windows/mcfgthreads/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/windows/mcfgthreads/default.nix b/pkgs/os-specific/windows/mcfgthreads/default.nix
index 122848a4e6ca..45c80ab89796 100644
--- a/pkgs/os-specific/windows/mcfgthreads/default.nix
+++ b/pkgs/os-specific/windows/mcfgthreads/default.nix
@@ -7,8 +7,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "lhmouse";
     repo = "mcfgthread";
-    rev = "9570e5ca7b98002d707c502c919d951bf256b9c6";
-    sha256 = "10y2x3x601a7c1hkd6zlr3xpfsnlr05xl28v23clf619756a5755";
+    rev = "c446cf4fcdc262fc899a188a4bb7136284c34222";
+    sha256 = "1ib90lrd4dz8irq4yvzwhxqa86i5vxl2q2z3z04sf1i8hw427p2f";
   };
 
   outputs = [ "out" "dev" ];
@@ -18,10 +18,6 @@ stdenv.mkDerivation {
     rm -r "$sourceRoot/debug" "$sourceRoot/release"
   '';
 
-  postPatch = ''
-    substituteInPlace Makefile.am --replace '-Werror' ""
-  '';
-
   nativeBuildInputs = [
     autoreconfHook
   ];
