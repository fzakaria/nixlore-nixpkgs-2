From: "Alissa Ceres" <aqh+gh@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qpageview: init at 0.6.2
Date: Tue, 31 Jan 2023 13:28:08 +0000
Message-ID: <213772.patch.42820e6b2e3d@nixpkgs.nixlore.dev>
In-Reply-To: <213772@nixpkgs.nixlore.dev>
References: <213772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213772/commits/42820e6b2e3d8c088eb9559806ff11fa7444931c
X-GitHub-Login: esceral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed by frescobaldi >= 3.2
---
 .../python-modules/qpageview/default.nix      | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/qpageview/default.nix

diff --git a/pkgs/development/python-modules/qpageview/default.nix b/pkgs/development/python-modules/qpageview/default.nix
new file mode 100644
index 000000000000..896c95cf2e9b
--- /dev/null
+++ b/pkgs/development/python-modules/qpageview/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, buildPythonPackage
+, pythonOlder
+, pyqt5
+, poppler-qt5
+, pycups
+}:
+
+buildPythonPackage rec {
+  pname = "qpageview";
+  version = "0.6.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "frescobaldi";
+    repo = "qpageview";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-XFMTOD7ums8sbFHUViEI9q6/rCjUmEtXAdd3/OmLsHU";
+  };
+
+  propagatedBuildInputs = [ pyqt5 poppler-qt5 pycups ];
+
+  meta = with lib; {
+    description = "A page based document viewer widget for Qt5/PyQt5";
+    homepage = "https://qpageview.org/";
+    # Licensing is a little unclear, https://github.com/frescobaldi/qpageview/issues/15
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.ceres ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cea21c667260..47a128828742 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9711,6 +9711,8 @@ self: super: with self; {
 
   qnapstats = callPackage ../development/python-modules/qnapstats { };
 
+  qpageview = callPackage ../development/python-modules/qpageview { };
+
   qrcode = callPackage ../development/python-modules/qrcode { };
 
   qreactor = callPackage ../development/python-modules/qreactor { };
