From: "Markus Schneider" <mschneider@linkdot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.dash-bootstrap-components: init at version 1.3.0
Date: Tue, 10 Jan 2023 16:55:27 +0000
Message-ID: <210068.patch.d43bfac67c2d@nixpkgs.nixlore.dev>
In-Reply-To: <210068@nixpkgs.nixlore.dev>
References: <210068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210068/commits/d43bfac67c2db4d1a7c4500e730578e5877e6fdc
X-GitHub-Login: feijoas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dash-bootstrap-components/default.nix     | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/dash-bootstrap-components/default.nix

diff --git a/pkgs/development/python-modules/dash-bootstrap-components/default.nix b/pkgs/development/python-modules/dash-bootstrap-components/default.nix
new file mode 100644
index 000000000000..c01ddc6404c5
--- /dev/null
+++ b/pkgs/development/python-modules/dash-bootstrap-components/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, dash
+}:
+
+buildPythonPackage rec {
+  pname = "dash-bootstrap-components";
+  version = "1.3.0";
+
+  src = fetchPypi {
+    pname = "dash-bootstrap-components";
+    inherit version;
+    sha256 = "sha256-8S8pn9yRlDxw15UElJNlpiL9nKWihLU1lC31zEecE1Q=";
+  };
+
+  propagatedBuildInputs = [ dash ];
+
+  # No tests in archive
+  doCheck = false;
+  pythonImportsCheck = [ "dash_bootstrap_components" ];
+
+  meta = with lib; {
+    description = "dash-bootstrap-components is a library of Bootstrap components for use with Plotly Dash";
+    homepage = "https://dash-bootstrap-components.opensource.faculty.ai/";
+    license = licenses.asl20;
+    maintainers = [ maintainers.mschneider ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de54351e3816..86cd21864a09 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2161,6 +2161,8 @@ self: super: with self; {
 
   dash = callPackage ../development/python-modules/dash { };
 
+  dash-bootstrap-components = callPackage ../development/python-modules/dash-bootstrap-components { };
+
   dash-core-components = callPackage ../development/python-modules/dash-core-components { };
 
   dash-html-components = callPackage ../development/python-modules/dash-html-components { };
