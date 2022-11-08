From: "Dmitry Ivankov" <divanorama@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] sbclPackages.gsll: mark as broken
Date: Tue, 08 Nov 2022 22:31:45 +0000
Message-ID: <200285.patch.53c26f20c840@nixpkgs.nixlore.dev>
In-Reply-To: <200285@nixpkgs.nixlore.dev>
References: <200285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200285/commits/53c26f20c840e96a229d4bc807307ffeecb374f4
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails with
```
  Unable to load any of the alternatives:
   ("libgslcblas.so.0" "libgslcblas.so")
```
and seems like this should be
https://www.gnu.org/software/gsl/doc/html/cblas.html
which doesn't seem to be packaged in nixpkgs

ZHF: #199919
---
 pkgs/development/lisp-modules-new/imported.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/lisp-modules-new/imported.nix b/pkgs/development/lisp-modules-new/imported.nix
index 2a03a83f71ae..a9a15d96d43c 100644
--- a/pkgs/development/lisp-modules-new/imported.nix
+++ b/pkgs/development/lisp-modules-new/imported.nix
@@ -35997,6 +35997,10 @@ in {
     });
     systems = [ "gsll" ];
     lispLibs = [ (getAttr "alexandria" pkgs) (getAttr "foreign-array" pkgs) (getAttr "cffi-grovel" pkgs) (getAttr "cffi-libffi" pkgs) (getAttr "lisp-unit" pkgs) (getAttr "metabang-bind" pkgs) (getAttr "trivial-features" pkgs) (getAttr "trivial-garbage" pkgs) ];
+    meta = {
+      # needs "nativeInputs=" with libgslcblas.so
+      broken = true;
+    };
   };
   gt = {
     pname = "gt";
