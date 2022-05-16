From: "Edd Steel" <edward@treasure-data.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsMacport: 27.2-8.3 -> 28.1-9.0
Date: Mon, 16 May 2022 22:08:10 +0000
Message-ID: <173317.patch.05871e382dcc@nixpkgs.nixlore.dev>
In-Reply-To: <173317@nixpkgs.nixlore.dev>
References: <173317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173317/commits/05871e382dcc348a79be615de09b896d19e7cfef
X-GitHub-Login: eddsteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://www.gnu.org/software/emacs/news/NEWS.28.1
- https://bitbucket.org/mituharu/emacs-mac/commits/5a223c7f2ef4c31abbd46367b6ea83cd19d30aa7#chg-ChangeLog.3
---
 pkgs/applications/editors/emacs/macport.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs/macport.nix b/pkgs/applications/editors/emacs/macport.nix
index 867f7214d318..8d210f822bf3 100644
--- a/pkgs/applications/editors/emacs/macport.nix
+++ b/pkgs/applications/editors/emacs/macport.nix
@@ -5,20 +5,20 @@
 
 stdenv.mkDerivation rec {
   pname = "emacs";
-  version = "27.2";
+  version = "28.1";
 
   emacsName = "emacs-${version}";
-  macportVersion = "8.3";
+  macportVersion = "9.0";
   name = "emacs-mac-${version}-${macportVersion}";
 
   src = fetchurl {
     url = "mirror://gnu/emacs/${emacsName}.tar.xz";
-    sha256 = "1ff182gjw9wqsbx1kj5gl2r5pbqhp4ar54g04j33fgz6g17cr9xl";
+    sha256 = "1qbmmmhnjhn4lvzsnyk7l5ganbi6wzbm38jc1a7hhyh3k78b7c98";
   };
 
   macportSrc = fetchurl {
     url = "ftp://ftp.math.s.chiba-u.ac.jp/emacs/${emacsName}-mac-${macportVersion}.tar.gz";
-    sha256 = "0q4lbk3nb8rz1ibmf23plgsh8sx2wvhry5bf5mivgz4m4b6s2yij";
+    sha256 = "10gyynz8wblz6r6dkk12m98kjbsmdwcbrhxpmsjylmdqmjxhlj4m";
     name = "${emacsName}-mac-${macportVersion}.tar.xz"; # It's actually compressed with xz, not gz
   };
 
@@ -57,7 +57,6 @@ stdenv.mkDerivation rec {
     substituteInPlace Makefile.in --replace '/bin/pwd' 'pwd'
     substituteInPlace lib-src/Makefile.in --replace '/bin/pwd' 'pwd'
 
-
     # Reduce closure size by cleaning the environment of the emacs dumper
     substituteInPlace src/Makefile.in \
       --replace 'RUN_TEMACS = ./temacs' 'RUN_TEMACS = env -i ./temacs'
@@ -114,7 +113,7 @@ stdenv.mkDerivation rec {
       extensions are distributed with GNU Emacs; others are available
       separately.
 
-      This is the "Mac port" addition to GNU Emacs 26. This provides a native
+      This is the "Mac port" addition to GNU Emacs. This provides a native
       GUI support for Mac OS X 10.6 - 10.12. Note that Emacs 23 and later
       already contain the official GUI support via the NS (Cocoa) port for
       Mac OS X 10.4 and later. So if it is good enough for you, then you
