From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cryptoparser: init at 0.8.0
Date: Sat, 06 Aug 2022 19:10:20 +0000
Message-ID: <185456.patch.31bf0a452313@nixpkgs.nixlore.dev>
In-Reply-To: <185456@nixpkgs.nixlore.dev>
References: <185456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185456/commits/31bf0a4523132b5f55edb2cfb2a22237bdac3480
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cryptoparser/default.nix   | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/cryptoparser/default.nix

diff --git a/pkgs/development/python-modules/cryptoparser/default.nix b/pkgs/development/python-modules/cryptoparser/default.nix
new file mode 100644
index 000000000000..cfac7f20376e
--- /dev/null
+++ b/pkgs/development/python-modules/cryptoparser/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, attrs
+, six
+, asn1crypto
+, python-dateutil
+}:
+
+buildPythonPackage rec {
+  pname = "cryptoparser";
+  version = "0.8.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-kJg8d1PoGIC0feefbJM8oyXcRyMGdg1wWkQUl/nSNCo=";
+  };
+
+  propagatedBuildInputs = [
+    attrs
+    six
+    asn1crypto
+    python-dateutil
+  ];
+
+  pythonImportsCheck = [ "cryptoparser" ];
+
+  meta = with lib; {
+    description = "Fast and flexible security protocol parser and generator";
+    homepage = "https://gitlab.com/coroner/cryptoparser";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ kranzes ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 850006795bca..c74039731bfb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2027,6 +2027,8 @@ in {
     inherit (pkgs.darwin.apple_sdk.frameworks) Security;
   };
 
+  cryptoparser = callPackage ../development/python-modules/cryptoparser { };
+
   crytic-compile = callPackage ../development/python-modules/crytic-compile { };
 
   csrmesh  = callPackage ../development/python-modules/csrmesh { };
