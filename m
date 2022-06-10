From: =?utf-8?q?Manuel_B=C3=A4renz?= <m.baerenz@sonnen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.dash-bootstrap-components: init at 1.1.0
Date: Fri, 10 Jun 2022 15:05:14 +0000
Message-ID: <177189.patch.b9a5e9fb3a3f@nixpkgs.nixlore.dev>
In-Reply-To: <177189@nixpkgs.nixlore.dev>
References: <177189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177189/commits/b9a5e9fb3a3fbca6265cb48b45daf95904da7d6d
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dash-bootstrap-components/default.nix     | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/dash-bootstrap-components/default.nix

diff --git a/pkgs/development/python-modules/dash-bootstrap-components/default.nix b/pkgs/development/python-modules/dash-bootstrap-components/default.nix
new file mode 100644
index 000000000000..bebd7a269c89
--- /dev/null
+++ b/pkgs/development/python-modules/dash-bootstrap-components/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, dash
+}:
+
+buildPythonPackage rec {
+  pname = "dash-bootstrap-components";
+  version = "1.1.0";
+
+  buildInputs = [
+    dash
+  ];
+
+  # Strange test failure:
+  # TypeError: calling <class 'dash_bootstrap_components._components.CardImg.CardImg'> returned CardImg(None), not a test
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "dash_bootstrap_components"
+  ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-NAdV08pNLlsnRfxnOYeF5nMJL67yCX4olfhYCxrRgW4=";
+  };
+
+  meta = with lib; {
+    description = "Library of Bootstrap components for use with Plotly Dash";
+    longDescription = ''
+      dash-bootstrap-components is a library of Bootstrap components for use with Plotly Dash,
+      that makes it easier to build consistently styled Dash apps with complex, responsive layouts.
+    '';
+    homepage = "https://github.com/facultyai/dash-bootstrap-components";
+    changelog = "https://raw.githubusercontent.com/owncloud/pyocclient/master/docs/source/CHANGES.rst";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ neosimsim turion ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6fd6fcae0409..88033395f942 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2073,6 +2073,8 @@ in {
 
   dash = callPackage ../development/python-modules/dash { };
 
+  dash-bootstrap-components = callPackage ../development/python-modules/dash-bootstrap-components { };
+
   dash-core-components = callPackage ../development/python-modules/dash-core-components { };
 
   dash-html-components = callPackage ../development/python-modules/dash-html-components { };
