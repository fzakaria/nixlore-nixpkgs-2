From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] python3Packages.jupyter-cache: init at 0.4.1
Date: Thu, 26 Nov 2020 14:06:13 +0000
Message-ID: <105036.patch.8b400995403d@nixpkgs.nixlore.dev>
In-Reply-To: <105036@nixpkgs.nixlore.dev>
References: <105036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105036/commits/8b400995403d5113389e378c04f7df9ac067c761
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyter-cache/default.nix  | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/jupyter-cache/default.nix

diff --git a/pkgs/development/python-modules/jupyter-cache/default.nix b/pkgs/development/python-modules/jupyter-cache/default.nix
new file mode 100644
index 000000000000..7eceae59afe0
--- /dev/null
+++ b/pkgs/development/python-modules/jupyter-cache/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, attrs
+, nbformat
+, nbdime
+, nbclient
+, sqlalchemy
+, pythonOlder
+, click-completion
+, click-log
+}:
+
+buildPythonPackage rec {
+  pname = "jupyter-cache";
+  version = "0.4.1";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "cbcac451af61f94703d8630a10356b0d8a169c04c794045c8b0af11777b217fe";
+  };
+
+  propagatedBuildInputs = [
+    attrs
+    nbformat
+    nbdime
+    nbclient
+    sqlalchemy
+  ];
+
+  checkInputs = [
+    click-completion
+    click-log
+  ];
+
+  meta = with lib; {
+    description = "A defined interface for working with a cache of jupyter notebooks";
+    homepage = https://github.com/ExecutableBookProject/jupyter-cache;
+    license = licenses.mit;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2fcb76705699..3dc9661ef6f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3198,6 +3198,8 @@ in {
 
   jupyter = callPackage ../development/python-modules/jupyter { };
 
+  jupyter-cache = callPackage ../development/python-modules/jupyter-cache { };
+
   jupyter-c-kernel = callPackage ../development/python-modules/jupyter-c-kernel { };
 
   jupyter_client = if isPy3k then
