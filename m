From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3 "Found duplicated packages in closure"
Date: Sat, 30 Sep 2023 10:42:29 +0000
Message-ID: <255810.c1741737894@nixpkgs.nixlore.dev>
In-Reply-To: <255810@nixpkgs.nixlore.dev>
References: <255810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255810#issuecomment-1741737894
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can see [the overrides are passed to pythonForBuild](https://github.com/NixOS/nixpkgs/blob/7b22218f11c9b8c3cc4b3baa97969201238d6783/pkgs/development/interpreters/python/passthrufun.nix#L94), so the why of the certificate not being there eludes me.

What I tested and seems to work is to not propagate sphinx, since most packages (with 4 exceptions) know to not depend on the propagated sphinx anyway and included either sphinx or sphinxHook explicitly. So this patch may be a better fix than the one above
```diff
diff --git a/pkgs/development/python-modules/sphinx-rtd-theme/default.nix b/pkgs/development/python-modules/sphinx-rtd-theme/default.nix
index 613f1998121..835e74bc992 100644
--- a/pkgs/development/python-modules/sphinx-rtd-theme/default.nix
+++ b/pkgs/development/python-modules/sphinx-rtd-theme/default.nix
@@ -27,10 +27,13 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     docutils
-    sphinx
     sphinxcontrib-jquery
   ];
 
+  buildInputs = [
+    sphinx
+  ];
+
   nativeBuildInputs = [
     pythonRelaxDepsHook
   ];
```
Tested for both native and cross compilation and they both build. Not sure how to check if the certificate is properly overriden tho.

Here's the 4 exceptions that needed to be patched (testing them rn, but don't see how they could fail)
```diff
diff --git a/pkgs/development/python-modules/django-payments/default.nix b/pkgs/development/python-modules/django-payments/default.nix
index 577a2ca5132..d9d7a5a9489 100644
--- a/pkgs/development/python-modules/django-payments/default.nix
+++ b/pkgs/development/python-modules/django-payments/default.nix
@@ -9,6 +9,7 @@
 , pythonOlder
 , requests
 , setuptools-scm
+, sphinx
 , sphinx-rtd-theme
 , stripe
 , xmltodict
@@ -56,7 +57,7 @@ buildPythonPackage rec {
     all = [ braintree /* suds-community */ mercadopago cryptography xmltodict stripe ];
     braintree = [ braintree ];
     cybersource = [ /* suds-community */ ];
-    docs = [ sphinx-rtd-theme ];
+    docs = [ sphinx sphinx-rtd-theme ];
     mercadopago = [ mercadopago ];
     sagepay = [ cryptography ];
     sofort = [ xmltodict ];
diff --git a/pkgs/development/python-modules/imantics/default.nix b/pkgs/development/python-modules/imantics/default.nix
index 3b02ac44034..05ac7299d58 100644
--- a/pkgs/development/python-modules/imantics/default.nix
+++ b/pkgs/development/python-modules/imantics/default.nix
@@ -3,6 +3,7 @@
 , lib
 , numpy
 , opencv3
+, sphinx
 , sphinx-rtd-theme
 , lxml
 , xmljson
@@ -22,6 +23,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     numpy
     opencv3
+    sphinx
     sphinx-rtd-theme
     lxml
     xmljson
diff --git a/pkgs/development/python-modules/omrdatasettools/default.nix b/pkgs/development/python-modules/omrdatasettools/default.nix
index 4448a686e1a..5f2b51b7701 100644
--- a/pkgs/development/python-modules/omrdatasettools/default.nix
+++ b/pkgs/development/python-modules/omrdatasettools/default.nix
@@ -10,6 +10,7 @@
 , pillow
 , pytestCheckHook
 , scikit-image
+, sphinx
 , sphinx-rtd-theme
 , sympy
 , pandas
@@ -39,6 +40,7 @@ buildPythonPackage rec {
     tqdm
     twine
     sympy
+    sphinx
     sphinx-rtd-theme
     pandas
     ipython
diff --git a/pkgs/development/python-modules/pydash/default.nix b/pkgs/development/python-modules/pydash/default.nix
index 14e7ffdfcd6..d05f6686c30 100644
--- a/pkgs/development/python-modules/pydash/default.nix
+++ b/pkgs/development/python-modules/pydash/default.nix
@@ -6,6 +6,7 @@
 , mock
 , pytestCheckHook
 , pythonOlder
+, sphinx
 , sphinx-rtd-theme
 }:
 
@@ -26,6 +27,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     invoke
     mock
+    sphinx
     sphinx-rtd-theme
     pytestCheckHook
   ];
```
