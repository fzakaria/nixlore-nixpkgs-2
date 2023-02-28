From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <k@galkowski.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/31] sbclPackages.math: fix build
Date: Tue, 28 Feb 2023 20:02:54 +0000
Message-ID: <218870.patch.653ba458347e@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870/commits/653ba458347e33ce31fce1c7402678bcdb5bed87
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a compile-time pathname into the home directory. It was patched to be
a function that works on run-time.
---
 .../lisp-modules/import/database/sqlite.lisp  |  1 -
 pkgs/development/lisp-modules/imported.nix    |  3 --
 .../math-no-compile-time-directory.patch      | 32 +++++++++++++++++++
 pkgs/development/lisp-modules/ql.nix          |  4 +++
 4 files changed, 36 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/lisp-modules/patches/math-no-compile-time-directory.patch

diff --git a/pkgs/development/lisp-modules/import/database/sqlite.lisp b/pkgs/development/lisp-modules/import/database/sqlite.lisp
index 33339cb017af..c25c5c7d47ca 100644
--- a/pkgs/development/lisp-modules/import/database/sqlite.lisp
+++ b/pkgs/development/lisp-modules/import/database/sqlite.lisp
@@ -85,7 +85,6 @@ in lib.makeScope pkgs.newScope (self: {")
    "hu.dwim.quasi-quote"
    ;; Tries to write in $HOME
    "ubiquitous"
-   "math"
    ;; Upstream bad packaging, multiple systems in clml.blas.asd
    "clml.blas.hompack"
    ;; Fails on SBCL due to heap exhaustion
diff --git a/pkgs/development/lisp-modules/imported.nix b/pkgs/development/lisp-modules/imported.nix
index 6ad57d9f2847..f830383bcc56 100644
--- a/pkgs/development/lisp-modules/imported.nix
+++ b/pkgs/development/lisp-modules/imported.nix
@@ -39439,9 +39439,6 @@ in lib.makeScope pkgs.newScope (self: {
     });
     systems = [ "math" ];
     lispLibs = [ (getAttr "cl-utilities" self) (getAttr "font-discovery" self) (getAttr "gsll" self) (getAttr "vgplot" self) ];
-    meta = {
-      broken = true;
-    };
   });
   mathkit = (build-asdf-system {
     pname = "mathkit";
diff --git a/pkgs/development/lisp-modules/patches/math-no-compile-time-directory.patch b/pkgs/development/lisp-modules/patches/math-no-compile-time-directory.patch
new file mode 100644
index 000000000000..7d16ee4cec36
--- /dev/null
+++ b/pkgs/development/lisp-modules/patches/math-no-compile-time-directory.patch
@@ -0,0 +1,32 @@
+--- a/src/gnuplot/gnuplot.lisp
++++ b/src/gnuplot/gnuplot.lisp
+@@ -24,8 +24,13 @@
+ 
+ (in-package :math/gnuplot)
+ 
+-(defparameter *default-gnuplot-direcroty*
+-  (ensure-directories-exist #P"~/gnuplot/"))
++
++
++(defun default-gnuplot-directory ()
++  (let ((directory (merge-pathnames
++                    (make-pathname :directory '(:relative "gnuplot"))
++                    (user-homedir-pathname))))
++    (ensure-directories-exist directory)))
+ 
+ ;;;; (directory-namestring *default-gnuplot-direcroty*)
+ 
+@@ -33,9 +38,9 @@
+   (assert (stringp f-name))
+   (assert (stringp f-ext))
+   (if (string= "" f-ext)
+-      (concatenate 'string (directory-namestring *default-gnuplot-direcroty*)
++      (concatenate 'string (directory-namestring (default-gnuplot-directory))
+                    f-name f-ext)
+-      (concatenate 'string (directory-namestring *default-gnuplot-direcroty*)
++      (concatenate 'string (directory-namestring (default-gnuplot-directory))
+                    f-name "." f-ext)))
+ 
+ (defun find-font-family (&key (family "Times New Roman"))
+
+Diff finished.  Fri Mar 10 20:05:26 2023
\ No newline at end of file
diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
index 81b237822229..40b0956d38df 100644
--- a/pkgs/development/lisp-modules/ql.nix
+++ b/pkgs/development/lisp-modules/ql.nix
@@ -199,6 +199,10 @@ let
     hu_dot_dwim_dot_graphviz = super.hu_dot_dwim_dot_graphviz.overrideLispAttrs (o: {
       nativeLibs = [ pkgs.graphviz ];
     });
+    math = super.math.overrideLispAttrs (o: {
+      patches = [ ./patches/math-no-compile-time-directory.patch ];
+      nativeLibs = [ pkgs.fontconfig ];
+    });
   });
 
   qlpkgs =
