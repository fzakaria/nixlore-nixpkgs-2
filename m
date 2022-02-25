From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.gtkme: init at version 1.5.1
Date: Fri, 25 Feb 2022 00:22:06 +0000
Message-ID: <161423.c1050389549@nixpkgs.nixlore.dev>
In-Reply-To: <161423@nixpkgs.nixlore.dev>
References: <161423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161423#issuecomment-1050389549
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So how does this work?
```diff
diff --git a/pkgs/development/python2-modules/gtkme/default.nix b/pkgs/development/python2-modules/gtkme/default.nix
index 71f88a74e46..1099e2c2d4b 100644
--- a/pkgs/development/python2-modules/gtkme/default.nix
+++ b/pkgs/development/python2-modules/gtkme/default.nix
@@ -19,6 +19,8 @@ buildPythonPackage rec {
   nativeBuildInputs = [ pkg-config gobject-introspection ];
   buildInputs = [ pygobject3 gtk3 ];
 
+  pythonImportsCheck = [ "gtkme" ];
+
   meta = with lib; {
     description = "Manages an Application with Gtk windows, forms, lists and other complex items easily";
     homepage = "https://gitlab.com/doctormo/gtkme";
```
gives
```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: gtkme
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/0qjdc4ilywc7rkvdc59qjr6llilhkkv3-python-2.7.18/lib/python2.7/importlib/__init__.py", line 37, in import_module
    __import__(name)
  File "/nix/store/f1ns2n2wk92vndq5hxg6jkk70crnk95z-python2.7-gtkme-1.5.3/lib/python2.7/site-packages/gtkme/__init__.py", line 35, in <module>
    gi.require_version('Gtk', '3.0')
  File "/nix/store/99zbidms5hmzlp2hlzrlnwzi3kf9rjh1-python2.7-pygobject-3.36.1/lib/python2.7/site-packages/gi/__init__.py", line 129, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
```
