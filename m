From: "Sylvain Fankhauser" <sylvain.fankhauser@liip.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.black: 19.10b0 -> 20.8b1
Date: Fri, 20 Nov 2020 09:19:22 +0000
Message-ID: <104368.patch.c95c5f0f863d@nixpkgs.nixlore.dev>
In-Reply-To: <104368@nixpkgs.nixlore.dev>
References: <104368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104368/commits/c95c5f0f863dcdf62c394b7c18ade2cd067db5bd
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/black/default.nix          | 16 +++++++----
 .../python-modules/black/tests.patch          | 27 +++++++++++++++++++
 2 files changed, 38 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/python-modules/black/tests.patch

diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
index 997f20e137db..c19a46a4844f 100644
--- a/pkgs/development/python-modules/black/default.nix
+++ b/pkgs/development/python-modules/black/default.nix
@@ -1,17 +1,17 @@
 { stdenv, buildPythonPackage, fetchPypi, pythonOlder
 , attrs, click, toml, appdirs, aiohttp, aiohttp-cors
 , glibcLocales, typed-ast, pathspec, regex
-, setuptools_scm, pytest }:
+, setuptools_scm, pytest, mypy-extensions }:
 
 buildPythonPackage rec {
   pname = "black";
-  version = "19.10b0";
+  version = "20.8b1";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0f8mr0yzj78q1dx7v6ggbgfir2wv0n5z2shfbbvfdq7910xbgvf2";
+    sha256 = "1spv6sldp3mcxr740dh3ywp25lly9s8qlvs946fin44rl1x5a0hw";
   };
 
   nativeBuildInputs = [ setuptools_scm ];
@@ -24,13 +24,19 @@ buildPythonPackage rec {
   # Don't know why these tests fails
   # Disable test_expression_diff, because it fails on darwin
   checkPhase = ''
-    LC_ALL="en_US.UTF-8" pytest \
+    PATH=$PATH:$out/bin LC_ALL="en_US.UTF-8" pytest \
       --deselect tests/test_black.py::BlackTestCase::test_expression_diff \
       --deselect tests/test_black.py::BlackTestCase::test_cache_multiple_files \
       --deselect tests/test_black.py::BlackTestCase::test_failed_formatting_does_not_get_cached
   '';
 
-  propagatedBuildInputs = [ attrs appdirs click toml aiohttp aiohttp-cors pathspec regex typed-ast ];
+  # `test_process_queue` refers to a file that’s not included in the built package
+  prePatch = ''
+    cp src/black_primer/primer.json tests/data
+  '';
+  patches = [ ./tests.patch ];
+
+  propagatedBuildInputs = [ attrs appdirs click toml aiohttp aiohttp-cors pathspec regex typed-ast mypy-extensions ];
 
   meta = with stdenv.lib; {
     description = "The uncompromising Python code formatter";
diff --git a/pkgs/development/python-modules/black/tests.patch b/pkgs/development/python-modules/black/tests.patch
new file mode 100644
index 000000000000..91ef23eea580
--- /dev/null
+++ b/pkgs/development/python-modules/black/tests.patch
@@ -0,0 +1,27 @@
+--- a/tests/test_primer.py
++++ b/tests/test_primer.py
+@@ -150,13 +150,13 @@ def test_gen_check_output(self) -> None:
+         if lib.WINDOWS:
+             return
+
+-        false_bin = "/usr/bin/false" if system() == "Darwin" else "/bin/false"
++        false_bin = "false"
+         with self.assertRaises(CalledProcessError):
+             loop.run_until_complete(lib._gen_check_output([false_bin]))
+
+         with self.assertRaises(asyncio.TimeoutError):
+             loop.run_until_complete(
+-                lib._gen_check_output(["/bin/sleep", "2"], timeout=0.1)
++                lib._gen_check_output(["sleep", "2"], timeout=0.1)
+             )
+
+     @event_loop()
+@@ -176,7 +176,7 @@ def test_git_checkout_or_rebase(self) -> None:
+     @event_loop()
+     def test_process_queue(self, mock_stdout: Mock) -> None:
+         loop = asyncio.get_event_loop()
+-        config_path = Path(lib.__file__).parent / "primer.json"
++        config_path = Path(__file__).parent / "data/primer.json"
+         with patch("black_primer.lib.git_checkout_or_rebase", return_false):
+             with TemporaryDirectory() as td:
+                 return_val = loop.run_until_complete(
