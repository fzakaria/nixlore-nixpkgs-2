From: "gbtb" <goodbetterthebeast3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qudida: init at 0.0.4
Date: Wed, 19 Oct 2022 14:00:03 +0000
Message-ID: <196764.patch.051a29e7cdd6@nixpkgs.nixlore.dev>
In-Reply-To: <196764@nixpkgs.nixlore.dev>
References: <196764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196764/commits/051a29e7cdd60a7d8925d457a1e90c2b12b2c68f
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qudida/default.nix         | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/qudida/default.nix

diff --git a/pkgs/development/python-modules/qudida/default.nix b/pkgs/development/python-modules/qudida/default.nix
new file mode 100644
index 000000000000..1a65f744426d
--- /dev/null
+++ b/pkgs/development/python-modules/qudida/default.nix
@@ -0,0 +1,47 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, lib
+, numpy
+, opencv4
+, scikit-learn
+, typing-extensions
+, pythonOlder
+, pythonRelaxDepsHook
+}:
+
+buildPythonPackage rec {
+  pname = "qudida";
+  version = "0.0.4";
+  format = "setuptools";
+
+
+  src = fetchFromGitHub {
+    owner = "arsenyinfo";
+    repo = "qudida";
+    rev = version;
+    sha256 = "sha256-4XQAdbqV6vRdwUDDdrilV9D8mGTUXUzPBWcX9LMwlvQ=";
+  };
+
+  disabled = pythonOlder "3.5.0";
+
+  nativeBuildInputs = [ pythonRelaxDepsHook ];
+  pythonRemoveDeps = [ "opencv-python-headless" ];
+
+  propagatedBuildInputs =
+    [ numpy scikit-learn typing-extensions opencv4 ];
+
+  doCheck = false; #tests seem to burn cpu endlessly without progress
+
+  pythonImportsCheck = [
+    "qudida"
+  ];
+
+  meta = with lib; {
+    description = "QUick and DIrty Domain Adaptation";
+    homepage = "https://github.com/arsenyinfo/qudida";
+    maintainers = with maintainers; [ gbtb ];
+    licence = licenses.mit;
+    platforms = opencv4.meta.platforms;
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d633e5ebdde9..8ee564e57c7f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9552,6 +9552,8 @@ in {
 
   quantum-gateway = callPackage ../development/python-modules/quantum-gateway { };
 
+  qudida = callPackage ../development/python-modules/qudida { };
+
   querystring_parser = callPackage ../development/python-modules/querystring-parser { };
 
   questionary = callPackage ../development/python-modules/questionary { };
