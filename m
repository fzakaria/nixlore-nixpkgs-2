From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.exchangelib: removed due to prolonged breakage
Date: Thu, 13 Aug 2020 06:33:01 +0000
Message-ID: <95313.patch.dd475a637e5e@nixpkgs.nixlore.dev>
In-Reply-To: <95313@nixpkgs.nixlore.dev>
References: <95313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95313/commits/dd475a637e5e9002ef8be06bdf4c02067e75124c
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/exchangelib/default.nix    | 33 -------------------
 .../exchangelib/skip_failing_test.patch       | 18 ----------
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 53 deletions(-)
 delete mode 100644 pkgs/development/python-modules/exchangelib/default.nix
 delete mode 100644 pkgs/development/python-modules/exchangelib/skip_failing_test.patch

diff --git a/pkgs/development/python-modules/exchangelib/default.nix b/pkgs/development/python-modules/exchangelib/default.nix
deleted file mode 100644
index ed2a7d69da89..000000000000
--- a/pkgs/development/python-modules/exchangelib/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ stdenv, fetchFromGitHub, buildPythonPackage,
-  lxml, tzlocal, python-dateutil, pygments, future, requests-kerberos,
-  defusedxml, cached-property, isodate, requests_ntlm, dnspython,
-  psutil, requests-mock, pyyaml
-}:
-
-buildPythonPackage rec {
-  pname = "exchangelib";
-  version = "1.12.2";
-
-  # tests are not present in the PyPI version
-  src = fetchFromGitHub {
-    owner = "ecederstrand";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "1p24fq6f46j0qd0ccb64mncxbnm2n9w0sqpl4zk113caaaxkpjil";
-  };
-
-  # one test is failing due to it trying to send a request to example.com
-  patches = [ ./skip_failing_test.patch ];
-  checkInputs = [ psutil requests-mock pyyaml ];
-  propagatedBuildInputs = [
-    lxml tzlocal python-dateutil pygments requests-kerberos
-    future defusedxml cached-property isodate requests_ntlm dnspython ];
-
-  meta = with stdenv.lib; {
-    description = "Client for Microsoft Exchange Web Services (EWS)";
-    homepage    = "https://github.com/ecederstrand/exchangelib";
-    license     = licenses.bsd2;
-    maintainers = with maintainers; [ catern ];
-    broken = true;
-  };
-}
diff --git a/pkgs/development/python-modules/exchangelib/skip_failing_test.patch b/pkgs/development/python-modules/exchangelib/skip_failing_test.patch
deleted file mode 100644
index 6c070acaf75a..000000000000
--- a/pkgs/development/python-modules/exchangelib/skip_failing_test.patch
+++ /dev/null
@@ -1,18 +0,0 @@
---- ./tests/__init__.py	1980-01-02 00:00:00.000000000 +0000
-+++ ./tests/__init__.py	1980-01-02 00:00:00.000000000 +0000
-@@ -301,6 +301,7 @@
-             self.assertEqual(id(base_p.thread_pool), id(p.thread_pool))
-             self.assertEqual(id(base_p._session_pool), id(p._session_pool))
- 
-+    @unittest.skip("no network connection inside the Nix sandbox")
-     def test_close(self):
-         proc = psutil.Process()
-         ip_addresses = {info[4][0] for info in socket.getaddrinfo(
-@@ -1257,6 +1258,7 @@
-         )
- 
- 
-+@unittest.skip("no network connection inside the Nix sandbox")
- class EWSTest(unittest.TestCase):
-     @classmethod
-     def setUpClass(cls):
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 08ef76a0246a..7c3ab1ec44b2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -699,8 +699,6 @@ in {
 
   ewmh = callPackage ../development/python-modules/ewmh { };
 
-  exchangelib = callPackage ../development/python-modules/exchangelib { };
-
   dcmstack = callPackage ../development/python-modules/dcmstack { };
 
   dbus-python = callPackage ../development/python-modules/dbus {
