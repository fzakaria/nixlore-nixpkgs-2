From: "Dzmitry Malyshau" <kvark@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.python-hglib: init at 2.6.1
Date: Wed, 17 Nov 2021 20:39:12 +0000
Message-ID: <146430.patch.634d44ab55ad@nixpkgs.nixlore.dev>
In-Reply-To: <146430@nixpkgs.nixlore.dev>
References: <146430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146430/commits/634d44ab55add35de6b12fb8d2b8288c40d50560
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for glean-sdk python module. It uses 2.6.1 specifically.
We'd need to relax the requirement and update it to 2.6.2 later.
---
 .../python-modules/python-hglib/default.nix   | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-hglib/default.nix

diff --git a/pkgs/development/python-modules/python-hglib/default.nix b/pkgs/development/python-modules/python-hglib/default.nix
new file mode 100644
index 000000000000..cf0cf42124ab
--- /dev/null
+++ b/pkgs/development/python-modules/python-hglib/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, python3Packages
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "python-hglib";
+  # https://bugzilla.mozilla.org/show_bug.cgi?id=1741686
+  version = "2.6.1";
+
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-fB+gy00zLdbshAmwR4fOukYj6X+zeGVvfKsLmWxso7I=";
+  };
+
+  buildInputs = [
+  ];
+
+  # attempts to create a temporary `HGTMP` folder
+  doCheck = false;
+
+  pythonImportsCheck = [ "hglib" ];
+
+  meta = with lib; {
+    description = "Library with a fast, convenient interface to Mercurial. It uses Mercurial’s command server for communication with hg.";
+    homepage = "https://www.mercurial-scm.org/wiki/PythonHglibs";
+    license = licenses.mit;
+    maintainers = [ maintainers.kvark ];
+  };
+}
