From: "Sebastian Pipping" <sebastian@pipping.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expat: 2.2.10 -> 2.3.0
Date: Sun, 09 May 2021 00:05:07 +0000
Message-ID: <122275.patch.ca1c290d81dd@nixpkgs.nixlore.dev>
In-Reply-To: <122275@nixpkgs.nixlore.dev>
References: <122275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122275/commits/ca1c290d81dd9460aec458d71f4f624ef618c10e
X-GitHub-Login: hartwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/expat/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/expat/default.nix b/pkgs/development/libraries/expat/default.nix
index ba9fb2b177de..c318dc74e1eb 100644
--- a/pkgs/development/libraries/expat/default.nix
+++ b/pkgs/development/libraries/expat/default.nix
@@ -6,13 +6,13 @@
 # files.
 
 let
-  version = "2.2.10";
+  version = "2.3.0";
 in stdenv.mkDerivation rec {
   name = "expat-${version}";
 
   src = fetchurl {
     url = "https://github.com/libexpat/libexpat/releases/download/R_${lib.replaceStrings ["."] ["_"] version}/${name}.tar.xz";
-    sha256 = "sha256-Xf5Tj4tbY/A+mO2sUg19mmpNIuSC5cltTQb8xUhcJfI=";
+    sha256 = "sha256-yqNPmbbjvOqFAlB+tlSaCoRRCyRKdI37KHJxstR0Z6k=";
   };
 
   outputs = [ "out" "dev" ]; # TODO: fix referrers
@@ -30,7 +30,7 @@ in stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    homepage = "http://www.libexpat.org/";
+    homepage = "https://libexpat.github.io/";
     description = "A stream-oriented XML parser library written in C";
     platforms = platforms.all;
     license = licenses.mit; # expat version
