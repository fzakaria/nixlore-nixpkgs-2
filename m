From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiocoap: init at 0.4b3
Date: Sun, 17 Jan 2021 09:57:13 +0000
Message-ID: <109482.rc559124066@nixpkgs.nixlore.dev>
In-Reply-To: <109482.patch.cd6aa10b7518@nixpkgs.nixlore.dev>
References: <109482@nixpkgs.nixlore.dev> <109482.patch.cd6aa10b7518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109482#discussion_r559124066
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiocoap/default.nix b/pkgs/development/python-modules/aiocoap/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    websockets
> +  ];
> +
> +  # Exclude failing test
> +  disabledTests = [
> +    "test_is_successful"
> +    "test_oscore_plugtest"
> +  ];

The breakage seems to be because it cannot find the required fixtures. Please be specific about why you disable tests.

```python
_____________________ ERROR at setup of test_is_successful _____________________
file /build/source/tests/fixtures.py, line 36
  def test_is_successful(testcase):
E       fixture 'testcase' not found
>       available fixtures: cache, capfd, capfdbinary, caplog, capsys, capsysbinary, doctest_namespace, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory
>       use 'pytest --fixtures [testpath]' for help on them.

/build/source/tests/fixtures.py:36
____________________________ ERROR at setup of test ____________________________
file /build/source/tests/test_oscore_plugtest.py, line 184
          test = lambda self, x=x: self._test_plugtestclient(x)
E       fixture 'self' not found
>       available fixtures: cache, capfd, capfdbinary, caplog, capsys, capsysbinary, doctest_namespace, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory
>       use 'pytest --fixtures [testpath]' for help on them.

/build/source/tests/test_oscore_plugtest.py:184
```

The reason this happens is, because they aren't marked as fixture for pytest, because the package isn't actually using pytest for tests.

https://github.com/chrysn/aiocoap/blob/0.4b3/tox.ini#L13-L15

```diff
diff --git a/pkgs/development/python-modules/aiocoap/default.nix b/pkgs/development/python-modules/aiocoap/default.nix
index 56d4fb0627f..39f19bfe2b5 100644
--- a/pkgs/development/python-modules/aiocoap/default.nix
+++ b/pkgs/development/python-modules/aiocoap/default.nix
@@ -10,6 +10,7 @@
 , sqlalchemy
 , uvloop
 , websockets
+, python
 }:
 
 buildPythonPackage rec {
@@ -36,16 +37,14 @@ buildPythonPackage rec {
   checkInputs = [
     cbor2
     linkheader
-    pytestCheckHook
     uvloop
     websockets
   ];
 
-  # Exclude failing test
-  disabledTests = [
-    "test_is_successful"
-    "test_oscore_plugtest"
-  ];
+  checkPhase = ''
+    ${python.interpreter} -m aiocoap.cli.defaults
+    ${python.interpreter} -m unittest discover -v
+  '';
 
   pythonImportsCheck = [ "aiocoap" ];
 
```
