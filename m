From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! aribb25: init at 0.2.7
Date: Fri, 28 Aug 2020 16:36:22 +0000
Message-ID: <96553.patch.954cf0795c74@nixpkgs.nixlore.dev>
In-Reply-To: <96553@nixpkgs.nixlore.dev>
References: <96553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96553/commits/954cf0795c743722632d4bb23914b3d1283f03a7
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/aribb25/default.nix | 24 +++++++++++++++----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/aribb25/default.nix b/pkgs/development/libraries/aribb25/default.nix
index 6ef881c500eb..ceae86985456 100644
--- a/pkgs/development/libraries/aribb25/default.nix
+++ b/pkgs/development/libraries/aribb25/default.nix
@@ -1,14 +1,17 @@
 { stdenv
+, lib
 , fetchFromGitLab
 , fetchpatch
 , autoreconfHook
 , pkgconfig
 , pcsclite
 , PCSC
+, xcbuild
 }:
 
 stdenv.mkDerivation rec {
   pname = "aribb25";
+  # FIXME: change the rev for fetchFromGitLab in next release
   version = "0.2.7";
 
   src = fetchFromGitLab {
@@ -20,19 +23,30 @@ stdenv.mkDerivation rec {
     sha256 = "1kb9crfqib0npiyjk4zb63zqlzbhqm35nz8nafsvdjd71qbd2amp";
   };
 
-  nativeBuildInputs = [ autoreconfHook pkgconfig ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkgconfig
+  ] ++ lib.optional stdenv.isDarwin xcbuild;
   buildInputs = if stdenv.isDarwin then [ PCSC ] else [ pcsclite ];
 
   patches = let
-    url = pr: "https://code.videolan.org/videolan/${pname}/-/merge_requests/${pr}.patch";
+    url = commit: "https://code.videolan.org/videolan/${pname}/-/commit/${commit}.diff";
   in [
     (fetchpatch {
-      name = "make-cli-pipes-work.patch";
-      url = url "3";
-      sha256 = "1sx4zb8c3hxbq81ykxijdl11bh1imw206qzx9319z35pyi7qdxjp";
+      name = "make-cli-pipes-work-1.patch";
+      url = url "0425184dbf3fdaf59854af5f530da88b2196a57b";
+      sha256 = "0ysm2jivpnqxz71vw1102616qxww2gx005i0c5lhi6jbajqsa1cd";
+    })
+    (fetchpatch {
+      name = "make-cli-pipes-work-2.patch";
+      url = url "cebabeab2bda065dca1c9f033b42d391be866d86";
+      sha256 = "1283kqv1r4rbaba0sv2hphkhcxgjkmh8ndlcd24fhx43nn63hd28";
     })
   ];
 
+  buildFlags =
+    lib.optional stdenv.isDarwin "pcsclite_CFLAGS=-I${PCSC}/Library/Frameworks/PCSC.framework/Headers";
+
   meta = with stdenv.lib; {
     homepage = "https://code.videolan.org/videolan/aribb25";
     description = "Sample implementation of the ARIB STD-B25 standard";
