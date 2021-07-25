From: "Vladimir Korolev" <balodja@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ompython: init at 3.3.0
Date: Sun, 25 Jul 2021 18:37:46 +0000
Message-ID: <131504.patch.cb80c167e877@nixpkgs.nixlore.dev>
In-Reply-To: <131504@nixpkgs.nixlore.dev>
References: <131504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131504/commits/cb80c167e877c9a8cad4cd19c0beef1fae69d093
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../python-modules/ompython/default.nix       | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/ompython/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bb494a917683..6c345efc0599 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1124,6 +1124,12 @@
     email = "sivaraman.balaji@gmail.com";
     name = "Balaji Sivaraman";
   };
+  balodja = {
+    email = "balodja@gmail.com";
+    github = "balodja";
+    githubId = 294444;
+    name = "Vladimir Korolev";
+  };
   baloo = {
     email = "nixpkgs@superbaloo.net";
     github = "baloo";
diff --git a/pkgs/development/python-modules/ompython/default.nix b/pkgs/development/python-modules/ompython/default.nix
new file mode 100644
index 000000000000..df39ea475f7f
--- /dev/null
+++ b/pkgs/development/python-modules/ompython/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, numpy
+, future
+, pyparsing
+, psutil
+, pyzmq
+}:
+
+buildPythonPackage rec {
+  pname = "OMPython";
+  version = "3.3.0";
+  disabled = pythonOlder "2.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "6ff325723db358f96d64d1c0621ca2fd8b3cd41c1a6dfe122b761facafa05c8c";
+  };
+
+  propagatedBuildInputs = [ numpy future pyparsing psutil pyzmq ];
+
+  meta = with lib; {
+    description = "OpenModelica Python interface that uses ZeroMQ";
+    homepage = "https://github.com/OpenModelica/OMPython";
+    license = with licenses; [ gpl3Only ];
+    maintainers = with maintainers; [ balodja ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9708579cabc8..f2fb2e62632b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4966,6 +4966,8 @@ in {
 
   omnilogic = callPackage ../development/python-modules/omnilogic { };
 
+  ompython = callPackage ../development/python-modules/ompython { };
+
   ondilo = callPackage ../development/python-modules/ondilo { };
 
   onkyo-eiscp = callPackage ../development/python-modules/onkyo-eiscp { };
