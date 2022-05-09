From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] palemoon: Re-export correct stdenv tools
Date: Mon, 09 May 2022 21:48:22 +0000
Message-ID: <172253.patch.e8a37743ae2d@nixpkgs.nixlore.dev>
In-Reply-To: <172253@nixpkgs.nixlore.dev>
References: <172253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172253/commits/e8a37743ae2dd5f10dc6411242bbe9ce382e9b8c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a workaround for https://github.com/NixOS/nixpkgs/issues/172249.

By re-exporting build tool envvars with full paths to the stdenv's tools,
we can work around the tainted environment & PATH.
---
 pkgs/applications/networking/browsers/palemoon/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
index eacc66271d5a..ae9aa414b015 100644
--- a/pkgs/applications/networking/browsers/palemoon/default.nix
+++ b/pkgs/applications/networking/browsers/palemoon/default.nix
@@ -106,6 +106,13 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs ./mach
+
+    # https://github.com/NixOS/nixpkgs/issues/172249
+    export CC=${stdenv.cc}/bin/$CC
+    export CXX=${stdenv.cc}/bin/$CXX
+    export AS=${stdenv.cc}/bin/$AS
+    export LD=${stdenv.cc}/bin/$LD
+    export STRIP=${stdenv.cc}/bin/$STRIP
   '';
 
   configurePhase = ''
