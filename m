From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] python3Packages.pocketsphinx: init at 0.1.15
Date: Thu, 24 Feb 2022 00:29:21 +0000
Message-ID: <161596.patch.49d0128210ea@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596/commits/49d0128210ea5c3abaa63fd54ea2fbadbd6cee4b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pocketsphinx/default.nix   | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/pocketsphinx/default.nix

diff --git a/pkgs/development/python-modules/pocketsphinx/default.nix b/pkgs/development/python-modules/pocketsphinx/default.nix
new file mode 100644
index 000000000000..4f43cb06ac70
--- /dev/null
+++ b/pkgs/development/python-modules/pocketsphinx/default.nix
@@ -0,0 +1,58 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+# compile time
+, swig
+
+# runtime
+, alsa-lib
+, pulseaudio
+
+# tests
+, python
+}:
+
+let
+  pname = "pocketsphinx";
+  version = "0.1.15";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "AzatAI";
+    repo = "pocketsphinx-python";
+    rev = "v${version}";
+    #hash = "sha256:KJj4unrcqhvKREKFnMgbgrldy1FuKIWettr/serzGzc=";
+    hash = "sha256-6Lf5Y2mF7Hvjn7Z98axgXDDx08zmS+Ze7I2iERKXIaI=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    swig
+  ];
+
+  buildInputs = [
+    alsa-lib.dev
+    pulseaudio.dev
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    ${python.interpreter} -m unittest discover
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [
+    "pocketsphinx"
+  ];
+
+  meta = with lib; {
+    description = "Python interface to CMU Sphinxbase and Pocketsphinx libraries";
+    homepage = "https://github.com/AzatAI/pocketsphinx-python";
+    license = licenses.bsd2;
+    maintainers = teams.mycroft.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 287d2928a303..4f574d5a0d1a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6446,6 +6446,10 @@ in {
 
   pocket = callPackage ../development/python-modules/pocket { };
 
+  pocketsphinx = callPackage ../development/python-modules/pocketsphinx {
+    inherit (pkgs) alsa-lib pulseaudio;
+  };
+
   podcastparser = callPackage ../development/python-modules/podcastparser { };
 
   podcats = callPackage ../development/python-modules/podcats { };
