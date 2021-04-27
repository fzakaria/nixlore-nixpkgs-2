From: "French-isotope" <83166352+French-isotope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Create default.nix and folder for fbtftp
Date: Tue, 27 Apr 2021 14:04:10 +0000
Message-ID: <120871.patch.1c93672d651d@nixpkgs.nixlore.dev>
In-Reply-To: <120871@nixpkgs.nixlore.dev>
References: <120871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120871/commits/1c93672d651dfd60003c97b883c936042029066d
X-GitHub-Login: French-isotope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the package fbtftp with buildPythonPackage
---
 .../python-modules/fbtftp/default.nix         | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/development/python-modules/fbtftp/default.nix

diff --git a/pkgs/development/python-modules/fbtftp/default.nix b/pkgs/development/python-modules/fbtftp/default.nix
new file mode 100644
index 000000000000..17e3fd3ed104
--- /dev/null
+++ b/pkgs/development/python-modules/fbtftp/default.nix
@@ -0,0 +1,19 @@
+{ lib, buildPythonPackage, fetchPypi }:
+buildPythonPackage rec {
+  pname = "fbtftp";
+  version = "0.4";
+  
+  doCheck = false;
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0qbfwk2qbbv8z0mf3hyykkp32lisv7g64w26ki7rf8nifj2lgnn6";
+  };
+  
+  meta = {
+    description = "Facebook's implementation of a dynamic TFTP server framework";
+    homepage = "https://github.com/facebook/fbtftp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ guibou french-isotope ];
+  };
+}
