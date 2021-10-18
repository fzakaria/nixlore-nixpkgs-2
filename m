From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asc-key-to-qr-code-gif: 20180613 -> 20200304
Date: Mon, 18 Oct 2021 17:57:03 +0000
Message-ID: <142115.patch.310f3d01313b@nixpkgs.nixlore.dev>
In-Reply-To: <142115@nixpkgs.nixlore.dev>
References: <142115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142115/commits/310f3d01313b2b333e6634aa38309584900e476d
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes support for zbar, since it didn't work on my machine and
therefore can't test it.
---
 .../asc-key-to-qr-code-gif/default.nix        | 30 ++++++++-----------
 1 file changed, 12 insertions(+), 18 deletions(-)

diff --git a/pkgs/tools/security/asc-key-to-qr-code-gif/default.nix b/pkgs/tools/security/asc-key-to-qr-code-gif/default.nix
index 13327a84fff0..879e2fa8dd27 100644
--- a/pkgs/tools/security/asc-key-to-qr-code-gif/default.nix
+++ b/pkgs/tools/security/asc-key-to-qr-code-gif/default.nix
@@ -1,12 +1,14 @@
-{ lib, stdenv, fetchFromGitHub, imagemagick, qrencode
-, testQR ? false, zbar ? null
+{ lib
+, stdenv
+, fetchFromGitHub
+, imagemagick
+, makeWrapper
+, qrencode
 }:
 
-assert testQR -> zbar != false;
-
 stdenv.mkDerivation {
   pname = "asc-key-to-qr-code-gif";
-  version = "20180613";
+  version = "20200304";
 
   src = fetchFromGitHub {
     owner = "yishilin14";
@@ -19,21 +21,13 @@ stdenv.mkDerivation {
   dontStrip = true;
   dontPatchELF = true;
 
-  preInstall = let
-    substitutions = [
-      ''--replace "convert" "${imagemagick}/bin/convert"''
-      ''--replace "qrencode" "${qrencode.bin}/bin/qrencode"''
-    ] ++ lib.optional testQR [
-      ''--replace "hash zbarimg" "true"'' # hash does not work on NixOS
-      ''--replace "$(zbarimg --raw" "$(${zbar.out}/bin/zbarimg --raw"''
-    ];
-  in ''
-    substituteInPlace asc-to-gif.sh ${lib.concatStringsSep " " substitutions}
-  '';
+  buildInputs = [ makeWrapper ];
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp * $out/bin/
+    install -Dm755 asc-to-gif.sh -t $out/bin
+
+    wrapProgram $out/bin/asc-to-gif.sh \
+      --prefix PATH ":" ${lib.makeBinPath [ imagemagick qrencode ]}
   '';
 
   meta = with lib; {
