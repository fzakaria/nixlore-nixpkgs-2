From: "obadz" <obadz-git@obadz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pysrs: init at 1.0.3
Date: Sun, 01 Jan 2023 11:50:52 +0000
Message-ID: <208610.patch.02071645ac9f@nixpkgs.nixlore.dev>
In-Reply-To: <208610@nixpkgs.nixlore.dev>
References: <208610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208610/commits/02071645ac9f23c5cc997f86cde86aa758d95829
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysrs/default.nix          | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysrs/default.nix

diff --git a/pkgs/development/python-modules/pysrs/default.nix b/pkgs/development/python-modules/pysrs/default.nix
new file mode 100644
index 000000000000..cb770924259b
--- /dev/null
+++ b/pkgs/development/python-modules/pysrs/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, bsddb3
+}:
+
+buildPythonPackage rec {
+  pname = "pysrs";
+  version = "1.0.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-GmtjadY/rESlD3s2k4Ftm2xxYPCecLCyXs5XDJU1R9g=";
+  };
+
+  nativeBuildInputs = [ ];
+
+  propagatedBuildInputs = [ bsddb3 ];
+
+  preCheck = ''
+    rm -v testd.py testSRS.py
+  '';
+
+  meta = with lib; {
+    description = "Python SRS (Sender Rewriting Scheme) library";
+    homepage = "https://pypi.org/project/pysrs/";
+    license = licenses.psfl;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9cf195fda325..dd9f94a0e8e5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8757,6 +8757,8 @@ self: super: with self; {
 
   pysrt = callPackage ../development/python-modules/pysrt { };
 
+  pysrs = callPackage ../development/python-modules/pysrs { };
+
   pyssim = callPackage ../development/python-modules/pyssim { };
 
   pystache = callPackage ../development/python-modules/pystache { };
