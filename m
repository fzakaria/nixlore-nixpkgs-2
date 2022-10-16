From: "Kat Inskip" <kat@inskip.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.requests-oauth: init at 0.4.1
Date: Sun, 16 Oct 2022 18:55:42 +0000
Message-ID: <196309.patch.bfbd5504d51f@nixpkgs.nixlore.dev>
In-Reply-To: <196309@nixpkgs.nixlore.dev>
References: <196309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196309/commits/bfbd5504d51f05ccc479c58f659f067b456b98a1
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/requests-oauth/default.nix | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/requests-oauth/default.nix

diff --git a/pkgs/development/python-modules/requests-oauth/default.nix b/pkgs/development/python-modules/requests-oauth/default.nix
new file mode 100644
index 000000000000..6b55f40dac98
--- /dev/null
+++ b/pkgs/development/python-modules/requests-oauth/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchPypi
+, requests
+}:
+
+buildPythonPackage rec {
+  pname = "requests-oauth";
+  version = "0.4.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-nBsHOJZ+8cD28Osf8JpwAEmc0HpgnqjxdwtRW5U69pI=";
+  };
+
+  propagatedBuildInputs = [
+    requests
+  ];
+
+  doCheck = false; # disabled due to Python 2 tests (?) - missing parenthesis
+
+  meta = {
+    description = "Python's Requests OAuth (Open Authentication) plugin";
+    homepage = "https://github.com/maraujop/requests-oauth";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ kittywitch ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5823cd11d4ac..2cb9621f0ce3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9730,6 +9730,8 @@ in {
 
   requests_ntlm = callPackage ../development/python-modules/requests_ntlm { };
 
+  requests-oauth = callPackage ../development/python-modules/requests-oauth { };
+
   requests-oauthlib = callPackage ../development/python-modules/requests-oauthlib { };
 
   requests-pkcs12 = callPackage ../development/python-modules/requests-pkcs12 { };
