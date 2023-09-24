From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python3Packages.python3-saml: skip (more) tests with expired test data
Date: Sun, 24 Sep 2023 06:34:55 +0000
Message-ID: <257026.patch.b91cf685d37f@nixpkgs.nixlore.dev>
In-Reply-To: <257026@nixpkgs.nixlore.dev>
References: <257026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257026/commits/b91cf685d37f9d6a6c301c08d9eae2ab81afed09
X-GitHub-Login: abhillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 94387ebcfa1fa9259cc28cfc60c1446110432422)
---
 .../python-modules/python3-saml/default.nix   |  3 ++
 .../python3-saml/skip-broken-tests.patch      | 28 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/python3-saml/skip-broken-tests.patch

diff --git a/pkgs/development/python-modules/python3-saml/default.nix b/pkgs/development/python-modules/python3-saml/default.nix
index f3a55cfb7f56..981f963db389 100644
--- a/pkgs/development/python-modules/python3-saml/default.nix
+++ b/pkgs/development/python-modules/python3-saml/default.nix
@@ -29,6 +29,9 @@ buildPythonPackage rec {
       url = "https://github.com/SAML-Toolkits/python3-saml/commit/bd65578e5a21494c89320094c61c1c77250bea33.diff";
       hash = "sha256-9Trew6R5JDjtc0NRGoklqMVDEI4IEqFOdK3ezyBU6gI=";
     })
+    # skip tests with expired test data
+    # upstream issue: https://github.com/SAML-Toolkits/python3-saml/issues/373
+    ./skip-broken-tests.patch
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/python3-saml/skip-broken-tests.patch b/pkgs/development/python-modules/python3-saml/skip-broken-tests.patch
new file mode 100644
index 000000000000..ea845e7da3de
--- /dev/null
+++ b/pkgs/development/python-modules/python3-saml/skip-broken-tests.patch
@@ -0,0 +1,28 @@
+diff --git a/tests/src/OneLogin/saml2_tests/response_test.py b/tests/src/OneLogin/saml2_tests/response_test.py
+index fbe714f..bbed3c2 100644
+--- a/tests/src/OneLogin/saml2_tests/response_test.py
++++ b/tests/src/OneLogin/saml2_tests/response_test.py
+@@ -562,6 +562,7 @@ class OneLogin_Saml2_Response_Test(unittest.TestCase):
+         response_2 = OneLogin_Saml2_Response(settings, xml_2)
+         self.assertTrue(response_2.check_one_condition())
+ 
++    @unittest.skip("test data expired")
+     def testCheckOneAuthnStatement(self):
+         """
+         Tests the check_one_authnstatement method of SamlResponse
+@@ -970,6 +971,7 @@ class OneLogin_Saml2_Response_Test(unittest.TestCase):
+         with self.assertRaisesRegex(Exception, 'Could not validate timestamp: expired. Check system clock.'):
+             response_2.is_valid(self.get_request_data(), raise_exceptions=True)
+ 
++    @unittest.skip("test data expired")
+     def testIsInValidNoStatement(self):
+         """
+         Tests the is_valid method of the OneLogin_Saml2_Response
+@@ -1080,6 +1082,7 @@ class OneLogin_Saml2_Response_Test(unittest.TestCase):
+         with self.assertRaisesRegex(Exception, 'Found an Attribute element with duplicated Name'):
+             response.get_attributes()
+ 
++    @unittest.skip("test data expired")
+     def testIsInValidDestination(self):
+         """
+         Tests the is_valid method of the OneLogin_Saml2_Response class
