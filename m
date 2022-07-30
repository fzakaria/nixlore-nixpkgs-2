From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] poke: move share/vim from $lib to $out
Date: Sat, 30 Jul 2022 03:08:00 +0000
Message-ID: <183876.patch.539569b7c077@nixpkgs.nixlore.dev>
In-Reply-To: <183876@nixpkgs.nixlore.dev>
References: <183876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183876/commits/539569b7c077cecc7592a253e0e6d3305b516886
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 45f46d31a65d9788e8b9225bf08dbe66dbb388f9)
---
 pkgs/applications/editors/poke/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
index 9e3f5f415029..cf85c0b591b2 100644
--- a/pkgs/applications/editors/poke/default.nix
+++ b/pkgs/applications/editors/poke/default.nix
@@ -52,6 +52,8 @@ in stdenv.mkDerivation rec {
   ++ lib.optional (!isCross) dejagnu;
 
   configureFlags = [
+    # libpoke depends on $datadir/poke, so we specify the datadir in
+    # $lib, and later move anything else it doesn't depend on to $out
     "--datadir=${placeholder "lib"}/share"
   ] ++ lib.optionals guiSupport [
     "--with-tcl=${tcl}/lib"
@@ -66,6 +68,7 @@ in stdenv.mkDerivation rec {
 
   postInstall = ''
     moveToOutput share/emacs "$out"
+    moveToOutput share/vim "$out"
   '';
 
   passthru = {
