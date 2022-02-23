From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ng: disable broken "slow_write_pdf" tests
Date: Wed, 23 Feb 2022 12:41:18 +0000
Message-ID: <158118.c1048742526@nixpkgs.nixlore.dev>
In-Reply-To: <158118@nixpkgs.nixlore.dev>
References: <158118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158118#issuecomment-1048742526
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `doCheck` defaults to true for python packaging
- order the `installPhase` before anything check-related
- instead of `cd src` use `pytestFlagsArray` to pass `src` as the path to find the tests below
- Drop `pytest` because it is included in `pytestCheckHook`
- Drop `pytest-cov` because only upstream cares about test coverage, for us it is noise at best

```patch
diff --git a/pkgs/applications/office/paperless-ng/default.nix b/pkgs/applications/office/paperless-ng/default.nix
index 88f546d9aef..15b129ae2a5 100644
--- a/pkgs/applications/office/paperless-ng/default.nix
+++ b/pkgs/applications/office/paperless-ng/default.nix
@@ -165,10 +165,16 @@ py.pkgs.pythonPackages.buildPythonApplication rec {
     zope_interface
   ];
 
-  doCheck = true;
+  installPhase = ''
+    mkdir -p $out/lib
+    cp -r . $out/lib/paperless-ng
+    chmod +x $out/lib/paperless-ng/src/manage.py
+    makeWrapper $out/lib/paperless-ng/src/manage.py $out/bin/paperless-ng \
+      --prefix PYTHONPATH : "$PYTHONPATH" \
+      --prefix PATH : "${path}"
+  '';
+
   checkInputs = with py.pkgs.pythonPackages; [
-    pytest
-    pytest-cov
     pytest-django
     pytest-env
     pytest-sugar
@@ -177,14 +183,7 @@ py.pkgs.pythonPackages.buildPythonApplication rec {
     pytestCheckHook
   ];
 
-  installPhase = ''
-    mkdir -p $out/lib
-    cp -r . $out/lib/paperless-ng
-    chmod +x $out/lib/paperless-ng/src/manage.py
-    makeWrapper $out/lib/paperless-ng/src/manage.py $out/bin/paperless-ng \
-      --prefix PYTHONPATH : "$PYTHONPATH" \
-      --prefix PATH : "${path}"
-  '';
+  pytestFlagsArray = [ "src "];
 
   # The tests require:
   # - PATH with runtime binaries
@@ -195,8 +194,8 @@ py.pkgs.pythonPackages.buildPythonApplication rec {
     export HOME=$(mktemp -d)
     export XDG_DATA_DIRS="${liberation_ttf}/share:$XDG_DATA_DIRS"
 
-    # This doesn't affect the `installPhase` because `pytestCheckPhase` is run afterwards
-    cd src
+    substituteInPlace src/setup.cfg \
+      --replace "--cov --cov-report=html" ""
   '';
 
   passthru = {
```
