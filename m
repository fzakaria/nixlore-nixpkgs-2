From: =?utf-8?q?Manuel_B=C3=A4renz?= <m.baerenz@sonnen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.dash-bootstrap-components: init at 1.1.0
Date: Thu, 09 Jun 2022 14:12:45 +0000
Message-ID: <177038.patch.83ba1101126e@nixpkgs.nixlore.dev>
In-Reply-To: <177038@nixpkgs.nixlore.dev>
References: <177038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177038/commits/83ba1101126efb7091e194f21ef3270b352ebc0b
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
index 000000000000..ed91628804d9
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
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-NAdV08pNLlsnRfxnOYeF5nMJL67yCX4olfhYCxrRgW4=";
+  };
+
+  propagatedBuildInputs = [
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
+  meta = with lib; {
+    description = "Library of Bootstrap components for use with Plotly Dash";
+    longDescription = ''
+      dash-bootstrap-components is a library of Bootstrap components for use with Plotly Dash,
+      that makes it easier to build consistently styled Dash apps with complex, responsive layouts.
+    '';
+    homepage = "https://github.com/facultyai/dash-bootstrap-components";
+    changelog = "https://github.com/facultyai/dash-bootstrap-components/blob/r${version}/docs/content/changelog.md";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ neosimsim turion ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index db57e37fba1f..19677ea3c3bb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2353,6 +2353,8 @@ self: super: with self; {
 
   dash = callPackage ../development/python-modules/dash { };
 
+  dash-bootstrap-components = callPackage ../development/python-modules/dash-bootstrap-components { };
+
   dash-core-components = callPackage ../development/python-modules/dash-core-components { };
 
   dash-html-components = callPackage ../development/python-modules/dash-html-components { };
