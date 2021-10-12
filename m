From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sphinxcontrib-ditaa: Init at 1.0.1
Date: Tue, 12 Oct 2021 04:21:50 +0000
Message-ID: <141319.patch.7eb46b9274fd@nixpkgs.nixlore.dev>
In-Reply-To: <141319@nixpkgs.nixlore.dev>
References: <141319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141319/commits/7eb46b9274fd0f3aa96a6363398a9dceb2ef0506
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../sphinxcontrib-ditaa/default.nix           | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix

diff --git a/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix b/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix
new file mode 100644
index 000000000000..c61a24791986
--- /dev/null
+++ b/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix
@@ -0,0 +1,31 @@
+{ buildPythonPackage
+, fetchPypi
+, docutils
+, ditaa
+, lib
+, sphinx
+, substituteAll
+}:
+
+buildPythonPackage rec {
+  pname = "sphinxcontrib-ditaa";
+  version = "1.0.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0kpqqf7cn66i3zpmwb3rda847shlfdspcxngnjzhk2jwpn5k2ykm";
+  };
+
+  doCheck = false;
+
+  propagatedBuildInputs = [ ditaa docutils sphinx ];
+
+  # no tests in package
+
+  meta = with lib; {
+    description = "ditaa extension for Sphinx";
+    homepage = "https://pypi.org/project/sphinxcontrib-ditaa";
+    maintainers = with maintainers; [ felixsinger ];
+    license = licenses.bsd0;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e6d6a08447a5..47c3d6f962fe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8601,6 +8601,8 @@ in {
 
   sphinxcontrib-devhelp = callPackage ../development/python-modules/sphinxcontrib-devhelp { };
 
+  sphinxcontrib-ditaa = callPackage ../development/python-modules/sphinxcontrib-ditaa { };
+
   sphinxcontrib-excel-table = callPackage ../development/python-modules/sphinxcontrib-excel-table { };
 
   sphinxcontrib-fulltoc = callPackage ../development/python-modules/sphinxcontrib-fulltoc { };
