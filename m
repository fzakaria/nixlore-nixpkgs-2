From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] pythonPackages.zope_bobodoctestumentation: init 2.2.0
Date: Thu, 02 Sep 2021 18:31:13 +0000
Message-ID: <136491.patch.f8a8f347fe15@nixpkgs.nixlore.dev>
In-Reply-To: <136491@nixpkgs.nixlore.dev>
References: <136491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136491/commits/f8a8f347fe159c2f3e93eb7a3835ce1b298cb723
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zope_bobodoctestumentation/default.nix    | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/zope_bobodoctestumentation/default.nix

diff --git a/pkgs/development/python-modules/zope_bobodoctestumentation/default.nix b/pkgs/development/python-modules/zope_bobodoctestumentation/default.nix
new file mode 100644
index 000000000000..5d04b36a21f6
--- /dev/null
+++ b/pkgs/development/python-modules/zope_bobodoctestumentation/default.nix
@@ -0,0 +1,29 @@
+{ lib, buildPythonPackage, fetchPypi
+, manuel, six, webtest, zope_testing
+}:
+
+buildPythonPackage rec {
+  pname = "zope_bobodoctestumentation";
+  version = "2.2.0";
+
+  src = fetchPypi {
+    pname = "bobodoctestumentation";
+    inherit version;
+    sha256 = "ad61cd5753c58351940dfdc9713d4c188bf51f7bd793626f82e6f1f93f328195";
+  };
+
+  propagatedBuildInputs = [
+    manuel
+    six
+    webtest
+    zope_testing
+  ];
+
+  meta = with lib; {
+    description = "Bobo tests and documentation";
+    downloadPage = "https://pypi.org/project/bobodoctestumentation/";
+    homepage = "https://github.com/zopefoundation/bobo/tree/master/bobodoctestumentation";
+    license = licenses.zpl21;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
