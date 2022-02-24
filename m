From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] python3Packages.lingua-franca: init at 0.4.2
Date: Thu, 24 Feb 2022 00:29:25 +0000
Message-ID: <161596.patch.e119cf9d09b4@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596/commits/e119cf9d09b4370f5c024911c50bdf5bb0256a1a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lingua-franca/default.nix  | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/lingua-franca/default.nix

diff --git a/pkgs/development/python-modules/lingua-franca/default.nix b/pkgs/development/python-modules/lingua-franca/default.nix
new file mode 100644
index 000000000000..7fa3a41296c9
--- /dev/null
+++ b/pkgs/development/python-modules/lingua-franca/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, python-dateutil
+, pytestCheckHook
+}:
+
+let
+  pname = "lingua-franca";
+  version = "0.4.2";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "setuptools";
+
+  src = fetchPypi {
+    pname = "lingua_franca";
+    inherit version;
+    sha256 = "sha256-c0qrlKkM8bqzgW92Jf6y7jcXmb3kmMs3vU2j5JkOXzI=";
+  };
+
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace "python-dateutil==2.6.0" "python-dateutil>=2.6.0"
+  '';
+
+  propagatedBuildInputs = [
+    python-dateutil
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "lingua_franca"
+  ];
+
+  meta = with lib; {
+    description = "Mycroft's multilingual text parsing and formatting library";
+    homepage = "https://github.com/MycroftAI/lingua-franca";
+    license = licenses.asl20;
+    maintainers = teams.mycroft.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1f34552c450b..a65731c951e9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4820,6 +4820,8 @@ in {
 
   line_profiler = callPackage ../development/python-modules/line_profiler { };
 
+  lingua-franca = callPackage ../development/python-modules/lingua-franca { };
+
   linkify-it-py = callPackage ../development/python-modules/linkify-it-py { };
 
   linode-api = callPackage ../development/python-modules/linode-api { };
