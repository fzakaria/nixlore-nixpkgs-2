From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] recoll: add withPython parameter
Date: Wed, 07 Jun 2023 17:52:06 +0000
Message-ID: <236492.patch.d0f448982be9@nixpkgs.nixlore.dev>
In-Reply-To: <236492@nixpkgs.nixlore.dev>
References: <236492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236492/commits/d0f448982be9b2d8cfba9a521d1f97f00526613b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compiling the recoll python modules does not work and is not
easy to fix; for now we disable them.
---
 pkgs/applications/search/recoll/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/search/recoll/default.nix b/pkgs/applications/search/recoll/default.nix
index cccb5680042d..daf611b91f7c 100644
--- a/pkgs/applications/search/recoll/default.nix
+++ b/pkgs/applications/search/recoll/default.nix
@@ -33,6 +33,7 @@
 , xapian
 , zlib
 , withGui ? true
+, withPython ? with stdenv; buildPlatform.canExecute hostPlatform
 }:
 
 mkDerivation rec {
@@ -48,6 +49,9 @@ mkDerivation rec {
     "--enable-recollq"
     "--disable-webkit"
     "--without-systemd"
+  ] ++ lib.optionals (!withPython) [
+    "--disable-python-module"
+    "--disable-python-chm"
   ] ++ lib.optionals (!withGui) [
     "--disable-qtgui"
     "--disable-x11mon"
@@ -67,7 +71,9 @@ mkDerivation rec {
   nativeBuildInputs = [
     file
     pkg-config
+  ] ++ lib.optionals withPython [
     python3Packages.setuptools
+  ] ++ [
     makeWrapper
     which
   ];
@@ -75,8 +81,10 @@ mkDerivation rec {
   buildInputs = [
     bison
     chmlib
+  ] ++ lib.optionals withPython [
     python3Packages.python
     python3Packages.mutagen
+  ] ++ [
     xapian
     zlib
   ] ++ lib.optionals withGui [
@@ -139,5 +147,8 @@ mkDerivation rec {
     license = licenses.gpl2Plus;
     platforms = platforms.unix;
     maintainers = with maintainers; [ jcumming ehmry ];
+
+    # `Makefile.am` assumes the ability to run the hostPlatform's python binary at build time
+    broken = withPython && (with stdenv; !buildPlatform.canExecute hostPlatform);
   };
 }
