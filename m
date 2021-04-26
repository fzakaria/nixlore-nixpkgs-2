From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mldonkey: remove byte code support
Date: Mon, 26 Apr 2021 19:10:14 +0000
Message-ID: <120776.patch.ff766159a526@nixpkgs.nixlore.dev>
In-Reply-To: <120776@nixpkgs.nixlore.dev>
References: <120776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120776/commits/ff766159a526d68b860f5b7fe382a7ed2e8f1b21
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nativeCompilers is only false in very rare cases (only on mips), so it's
really hard to test and maintain this code path. If someone else is able
to do that, they should readd this feature.
---
 .../networking/p2p/mldonkey/default.nix           | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/p2p/mldonkey/default.nix b/pkgs/applications/networking/p2p/mldonkey/default.nix
index 10eafcc7ffab..41b8a7d0b6c2 100644
--- a/pkgs/applications/networking/p2p/mldonkey/default.nix
+++ b/pkgs/applications/networking/p2p/mldonkey/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, ocamlPackages, zlib }:
 
-stdenv.mkDerivation (rec {
+stdenv.mkDerivation rec {
   pname = "mldonkey";
   version = "3.1.7-2";
 
@@ -28,15 +28,4 @@ stdenv.mkDerivation (rec {
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.unix;
   };
-} // (if !ocamlPackages.ocaml.nativeCompilers then
-{
-  # Byte code compilation (the ocaml opt compiler is not supported in some platforms)
-  buildPhase = "make mlnet.byte";
-  installPhase = ''
-    mkdir -p $out/bin
-    cp mlnet.byte $out/bin/mlnet
-  '';
-
-  # ocaml bytecode selfcontained binaries loose the bytecode if stripped
-  dontStrip = true;
-} else {}))
+}
