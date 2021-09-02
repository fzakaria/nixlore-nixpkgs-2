From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python2.pkgs.venusian: init at 1.2.0
Date: Thu, 02 Sep 2021 01:55:49 +0000
Message-ID: <136435.patch.251e7d8acfb7@nixpkgs.nixlore.dev>
In-Reply-To: <136435@nixpkgs.nixlore.dev>
References: <136435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136435/commits/251e7d8acfb727852ce2f1acb2142609035fafd7
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/venusian/1.2.0.nix         | 30 +++++++++++++++++++
 pkgs/top-level/python2-packages.nix           |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/venusian/1.2.0.nix

diff --git a/pkgs/development/python-modules/venusian/1.2.0.nix b/pkgs/development/python-modules/venusian/1.2.0.nix
new file mode 100644
index 000000000000..1cfffdf7620f
--- /dev/null
+++ b/pkgs/development/python-modules/venusian/1.2.0.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytest
+, pytest-cov
+, syncserver
+}:
+
+buildPythonPackage rec {
+  pname = "venusian";
+  version = "1.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "06842b7242b1039c0c28f6feef29016e7e7dd3caaeb476a193acf737db31ee38";
+  };
+
+  checkInputs = [ pytest pytest-cov ];
+
+  checkPhase = ''
+    pytest
+  '';
+
+  meta = with lib; {
+    description = "A library for deferring decorator actions";
+    homepage = "https://pylonsproject.org/";
+    license = licenses.bsd0;
+    maintainers = syncserver.maintainers;
+  };
+}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index caa44e5947e1..c7f0e6999367 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -652,6 +652,8 @@ with self; with super; {
 
   wxPython = self.wxPython30;
 
+  venusian = callPackage ../development/python-modules/venusian/1.2.0.nix { };
+
   vcrpy = callPackage ../development/python-modules/vcrpy/3.nix { };
 
   xcaplib = callPackage ../development/python-modules/xcaplib { };
