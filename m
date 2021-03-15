From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] add XStatic-Font-Awesome package
Date: Mon, 15 Mar 2021 15:12:20 +0000
Message-ID: <116429.patch.ebb548591689@nixpkgs.nixlore.dev>
In-Reply-To: <116429@nixpkgs.nixlore.dev>
References: <116429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116429/commits/ebb54859168998604042051b46e0bf044ace7b00
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../XStatic-Font-Awesome/default.nix          | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/XStatic-Font-Awesome/default.nix

diff --git a/pkgs/development/python-modules/XStatic-Font-Awesome/default.nix b/pkgs/development/python-modules/XStatic-Font-Awesome/default.nix
new file mode 100644
index 000000000000..257f962f1dcd
--- /dev/null
+++ b/pkgs/development/python-modules/XStatic-Font-Awesome/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "XStatic-Font-Awesome";
+  version = "4.7.0.0";
+
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "e01fb480caaa7c7963dcb3328a4700e631bef6070db0e8b685816d220e685f6c";
+  };
+
+  doCheck = false; # pypi version doesn't include tests
+
+  meta = {
+    description = "Font Awesome icons packaged for setuptools";
+    longDescription = ''
+        Font Awesome icons packaged for setuptools
+    '';
+    homepage = "https://opendev.org/openstack/xstatic-font-awesome";
+    license = lib.licenses.ofl;
+  };
+}
