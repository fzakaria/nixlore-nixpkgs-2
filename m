From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pypdf: Apply patch for CVE-2023-3646
Date: Sun, 20 Aug 2023 13:36:58 +0000
Message-ID: <250355.patch.13f2c6bf6ccd@nixpkgs.nixlore.dev>
In-Reply-To: <250355@nixpkgs.nixlore.dev>
References: <250355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250355/commits/13f2c6bf6ccd9827b5637d58259d5aacdfe19760
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/py-pdf/pypdf/security/advisories/GHSA-4vvm-4w3v-6mr8
---
 .../python-modules/pypdf/CVE-2023-36464.patch | 31 +++++++++++++++++++
 .../python-modules/pypdf/default.nix          |  7 +++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/pypdf/CVE-2023-36464.patch

diff --git a/pkgs/development/python-modules/pypdf/CVE-2023-36464.patch b/pkgs/development/python-modules/pypdf/CVE-2023-36464.patch
new file mode 100644
index 000000000000..3011aed17876
--- /dev/null
+++ b/pkgs/development/python-modules/pypdf/CVE-2023-36464.patch
@@ -0,0 +1,31 @@
+diff --git a/pypdf/generic/_data_structures.py b/pypdf/generic/_data_structures.py
+index 824dc16..15a0d0a 100644
+--- a/pypdf/generic/_data_structures.py
++++ b/pypdf/generic/_data_structures.py
+@@ -1002,7 +1002,7 @@ class ContentStream(DecodedStreamObject):
+                 # encountering a comment -- but read_object assumes that
+                 # following the comment must be the object we're trying to
+                 # read.  In this case, it could be an operator instead.
+-                while peek not in (b"\r", b"\n"):
++                while peek not in (b"\r", b"\n", b""):
+                     peek = stream.read(1)
+             else:
+                 operands.append(read_object(stream, None, self.forced_encoding))
+diff --git a/tests/test_reader.py b/tests/test_reader.py
+index 5f70ed3..911bf5c 100644
+--- a/tests/test_reader.py
++++ b/tests/test_reader.py
+@@ -1350,3 +1350,13 @@ def test_iss1689():
+     name = "iss1689.pdf"
+     in_pdf = PdfReader(BytesIO(get_pdf_from_url(url, name=name)))
+     in_pdf.pages[0]
++
++
++@pytest.mark.enable_socket()
++@pytest.mark.timeout(30)
++def test_iss1825():
++    url = "https://github.com/py-pdf/pypdf/files/11367871/MiFO_LFO_FEIS_NOA_Published.3.pdf"
++    name = "iss1825.pdf"
++    reader = PdfReader(BytesIO(get_pdf_from_url(url, name=name)))
++    page = reader.pages[0]
++    page.extract_text()
diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
index d5b152b603d1..9d00b50d9c22 100644
--- a/pkgs/development/python-modules/pypdf/default.nix
+++ b/pkgs/development/python-modules/pypdf/default.nix
@@ -20,6 +20,7 @@
 
 # tests
 , pytestCheckHook
+, pytest-timeout
 }:
 
 buildPythonPackage rec {
@@ -50,6 +51,11 @@ buildPythonPackage rec {
     myst-parser
   ];
 
+  patches = [
+    # https://github.com/py-pdf/pypdf/security/advisories/GHSA-4vvm-4w3v-6mr8
+    ./CVE-2023-36464.patch
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace "--disable-socket" ""
@@ -75,6 +81,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-timeout
   ] ++ passthru.optional-dependencies.full;
 
   pytestFlagsArray = [
