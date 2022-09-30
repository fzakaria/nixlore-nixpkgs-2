From: "Daphne Preston-Kendal" <git@dpk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix Chibi wrapping on Darwin to set shared library path
Date: Fri, 30 Sep 2022 11:24:26 +0000
Message-ID: <193690.patch.ead5032ce7d9@nixpkgs.nixlore.dev>
In-Reply-To: <193690@nixpkgs.nixlore.dev>
References: <193690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193690/commits/ead5032ce7d98322c9c56a311217f520a2a50a22
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #190889
---
 pkgs/development/interpreters/chibi/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/chibi/default.nix b/pkgs/development/interpreters/chibi/default.nix
index 4a8b639071ab..2b0e46714ea2 100644
--- a/pkgs/development/interpreters/chibi/default.nix
+++ b/pkgs/development/interpreters/chibi/default.nix
@@ -19,7 +19,13 @@ stdenv.mkDerivation rec {
 
   fixupPhase = ''
     wrapProgram "$out/bin/chibi-scheme" \
-      --prefix CHIBI_MODULE_PATH : "$out/share/chibi:$out/lib/chibi"
+      --prefix CHIBI_MODULE_PATH : "$out/share/chibi:$out/lib/chibi" ${
+        if stdenv.isDarwin then
+          '' \
+             --prefix DYLD_LIBRARY_PATH : "$out/lib"
+          ''
+        else ""
+      }
 
     for f in chibi-doc chibi-ffi snow-chibi; do
       substituteInPlace "$out/bin/$f" \
