From: "Juan Pablo Gomez Uribe" <juan_pablo_gomez@epam.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python: pytest-timeout 1.3.3 -> 1.4.2
Date: Wed, 09 Sep 2020 10:48:31 +0000
Message-ID: <97527.patch.0752fdf62907@nixpkgs.nixlore.dev>
In-Reply-To: <97527@nixpkgs.nixlore.dev>
References: <97527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97527/commits/0752fdf62907c5314064b1c78bccf0b253812671
X-GitHub-Login: jpgu-epam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-timeout/default.nix      | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-timeout/default.nix b/pkgs/development/python-modules/pytest-timeout/default.nix
index 3849fffd47c0..06d9c7458f76 100644
--- a/pkgs/development/python-modules/pytest-timeout/default.nix
+++ b/pkgs/development/python-modules/pytest-timeout/default.nix
@@ -8,27 +8,21 @@
 
 buildPythonPackage rec {
   pname = "pytest-timeout";
-  version = "1.3.3";
+  version = "1.4.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1cczcjhw4xx5sjkhxlhc5c1bkr7x6fcyx12wrnvwfckshdvblc2a";
-  };
-
-  patches = fetchpatch {
-    url = https://bitbucket.org/pytest-dev/pytest-timeout/commits/36998c891573d8ec1db1acd4f9438cb3cf2aee2e/raw;
-    sha256 = "05zc2w7mjgv8rm8i1cbxp7k09vlscmay5iy78jlzgjqkrx3wkf46";
+    sha256 = "0xnsigs0kmpq1za0d4i522sp3f71x5bgpdh3ski0rs74yqy13cr0";
   };
 
   checkInputs = [ pytest pexpect ];
   checkPhase = ''
-    # test_suppresses_timeout_when_pdb_is_entered fails under heavy load
-    pytest -ra -k 'not test_suppresses_timeout_when_pdb_is_entered'
+    pytest -ra -k 'not test_suppresses_timeout_when_debugger_is_entered and not test_cov'
   '';
 
   meta = with lib;{
     description = "py.test plugin to abort hanging tests";
-    homepage = https://bitbucket.org/pytest-dev/pytest-timeout/;
+    homepage = "https://github.com/pytest-dev/pytest-timeout";
     license = licenses.mit;
     maintainers = with maintainers; [ makefu costrouc ];
   };
