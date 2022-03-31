From: "Jean-Paul Calderone" <exarkun@twistedmatrix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tahoe-lafs: unstable-2021-07-09 -> 1.17.1
Date: Thu, 31 Mar 2022 17:46:50 +0000
Message-ID: <166601.patch.35e2af58cd95@nixpkgs.nixlore.dev>
In-Reply-To: <166601@nixpkgs.nixlore.dev>
References: <166601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166601/commits/35e2af58cd9536a806989f71a5baba35f0061585
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/tahoe-lafs/default.nix     | 39 ++++++++-----------
 .../p2p/tahoe-lafs/skip-tests.patch           | 28 +++++++++++++
 2 files changed, 44 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/tools/networking/p2p/tahoe-lafs/skip-tests.patch

diff --git a/pkgs/tools/networking/p2p/tahoe-lafs/default.nix b/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
index b0f4cd1f788a..9afd6aa2001b 100644
--- a/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
+++ b/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
@@ -1,4 +1,4 @@
-{ lib, nettools, python3Packages, texinfo, fetchFromGitHub }:
+{ lib, nettools, python3Packages, texinfo }:
 
 # FAILURES: The "running build_ext" phase fails to compile Twisted
 # plugins, because it tries to write them into Twisted's (immutable)
@@ -7,30 +7,24 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "tahoe-lafs";
-  version = "unstable-2021-07-09";
+  version = "1.17.1";
 
-  src = fetchFromGitHub {
-    owner = "tahoe-lafs";
-    repo = "tahoe-lafs";
-    rev = "8e28a9d0e02fde2388aca549da2b5c452ac4337f";
-    sha256 = "sha256-MuD/ZY+die7RCsuVdcePSD0DdwatXRi7CxW2iFt22L0=";
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "sha256:0whngh6j2k768kl70inrsn5l5r2mkw438fcmd7ygkr707w8grird";
   };
 
   outputs = [ "out" "doc" "info" ];
 
-  postPatch = ''
-    sed -i "src/allmydata/util/iputil.py" \
-        -es"|_linux_path = '/sbin/ifconfig'|_linux_path = '${nettools}/bin/ifconfig'|g"
+  patches = [ ./skip-tests.patch ];
 
+  postPatch = ''
     # Chroots don't have /etc/hosts and /etc/resolv.conf, so work around
     # that.
     for i in $(find src/allmydata/test -type f)
     do
       sed -i "$i" -e"s/localhost/127.0.0.1/g"
     done
-
-    sed -i 's/"zope.interface.*"/"zope.interface"/' src/allmydata/_auto_deps.py
-    sed -i 's/"pycrypto.*"/"pycrypto"/' src/allmydata/_auto_deps.py
   '';
 
   # Remove broken and expensive tests.
@@ -44,9 +38,6 @@ python3Packages.buildPythonApplication rec {
       # These require Tor and I2P.
       rm test_connections.py test_iputil.py test_hung_server.py test_i2p_provider.py test_tor_provider.py
 
-      # Fails due to the above tests missing
-      rm test_python3.py
-
       # Expensive
       rm test_system.py
     )
@@ -56,13 +47,15 @@ python3Packages.buildPythonApplication rec {
 
   # The `backup' command requires `sqlite3'.
   propagatedBuildInputs = with python3Packages; [
-    appdirs beautifulsoup4 characteristic distro eliot fixtures foolscap future
-    html5lib magic-wormhole netifaces pyasn1 pycrypto pyutil pyyaml recommonmark
-    service-identity simplejson sphinx_rtd_theme testtools treq twisted zfec
-    zope_interface
+    attrs appdirs autobahn cbor2 characteristic collections-extended
+    cryptography distro eliot fixtures foolscap future klein magic-wormhole
+    netifaces pyasn1 pyutil pyyaml recommonmark service-identity simplejson
+    six sphinx_rtd_theme testtools treq twisted zfec zope_interface
   ];
 
-  checkInputs = with python3Packages; [ mock hypothesis twisted ];
+  checkInputs = with python3Packages; [
+    beautifulsoup4 html5lib mock hypothesis twisted tenacity prometheus-client
+  ];
 
   # Install the documentation.
   postInstall = ''
@@ -80,7 +73,7 @@ python3Packages.buildPythonApplication rec {
   '';
 
   checkPhase = ''
-    trial --rterrors allmydata
+    trial --rterrors --jobs $NIX_BUILD_CORES allmydata
   '';
 
   meta = with lib; {
@@ -93,7 +86,7 @@ python3Packages.buildPythonApplication rec {
     '';
     homepage = "https://tahoe-lafs.org/";
     license = [ licenses.gpl2Plus /* or */ "TGPPLv1+" ];
-    maintainers = with lib.maintainers; [ MostAwesomeDude ];
+    maintainers = with lib.maintainers; [ MostAwesomeDude exarkun ];
     platforms = platforms.gnu ++ platforms.linux;
   };
 }
diff --git a/pkgs/tools/networking/p2p/tahoe-lafs/skip-tests.patch b/pkgs/tools/networking/p2p/tahoe-lafs/skip-tests.patch
new file mode 100644
index 000000000000..ba0e231fef5d
--- /dev/null
+++ b/pkgs/tools/networking/p2p/tahoe-lafs/skip-tests.patch
@@ -0,0 +1,28 @@
+diff --git a/src/allmydata/test/test_storage_http.py b/src/allmydata/test/test_storage_http.py
+index 181b6d347..dd8aa7ee7 100644
+--- a/src/allmydata/test/test_storage_http.py
++++ b/src/allmydata/test/test_storage_http.py
+@@ -18,6 +18,7 @@ from base64 import b64encode
+ 
+ from twisted.internet.defer import inlineCallbacks
+ 
++from unittest import skip
+ from hypothesis import assume, given, strategies as st
+ from fixtures import Fixture, TempDir
+ from treq.testing import StubTreq
+@@ -225,6 +226,7 @@ class GenericHTTPAPITests(AsyncTestCase):
+         super(GenericHTTPAPITests, self).setUp()
+         self.http = self.useFixture(HttpTestFixture())
+ 
++    @skip("intermittent dirty reactor error")
+     @inlineCallbacks
+     def test_bad_authentication(self):
+         """
+@@ -240,6 +242,7 @@ class GenericHTTPAPITests(AsyncTestCase):
+             yield client.get_version()
+         self.assertEqual(e.exception.args[0], 401)
+ 
++    @skip("intermittent dirty reactor error")
+     @inlineCallbacks
+     def test_version(self):
+         """
