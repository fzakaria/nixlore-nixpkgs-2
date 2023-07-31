From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.fastf1: init at 3.0.7
Date: Mon, 31 Jul 2023 01:31:52 +0000
Message-ID: <246279.patch.a48dc43113c8@nixpkgs.nixlore.dev>
In-Reply-To: <246279@nixpkgs.nixlore.dev>
References: <246279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246279/commits/a48dc43113c8841fe77768980ba70db413edfe63
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastf1/default.nix         | 86 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastf1/default.nix

diff --git a/pkgs/development/python-modules/fastf1/default.nix b/pkgs/development/python-modules/fastf1/default.nix
new file mode 100644
index 000000000000..1bd097fd9cd2
--- /dev/null
+++ b/pkgs/development/python-modules/fastf1/default.nix
@@ -0,0 +1,86 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, matplotlib
+, numpy
+, pandas
+, python-dateutil
+, requests
+, requests-cache
+, scipy
+, thefuzz
+, timple
+, websockets
+, pytestCheckHook
+, pytest-mpl
+, pytest-xdist
+, requests-mock
+, xdoctest
+}:
+
+buildPythonPackage rec {
+  pname = "fastf1";
+  version = "3.0.7";
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "theOehrly";
+    repo = "Fast-F1";
+    rev = "v${version}";
+    hash = "sha256-DsGhbCi5H3Z/SX6JBxLzrXP53IUqM2fxZTguWdrjVCA=";
+  };
+
+  propagatedBuildInputs = [
+    matplotlib
+    numpy
+    pandas
+    python-dateutil
+    requests
+    requests-cache
+    scipy
+    thefuzz
+    timple
+    websockets
+  ];
+
+  pythonImportsCheck = [
+  "fastf1"
+  "fastf1.ergast"
+  "fastf1.livetiming"
+  "fastf1.signalr_aio"
+  "fastf1.signalr_aio.events"
+  "fastf1.signalr_aio.hubs"
+  "fastf1.signalr_aio.transports"
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  checkInputs = [
+    pytest-mpl
+    pytest-xdist
+    requests-mock
+    xdoctest
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d);
+    mkdir test_cache
+    # Needed for doctests
+    mkdir -p $HOME/${if stdenv.isDarwin then "Library/Caches" else ".cache/fastf1"}/fastf1;
+  '';
+
+  disabledTestPaths = [
+    # Tests fail due to small differences in font rendering in images
+    "fastf1/tests/test_example_plots.py"
+  ];
+
+  meta = with lib; {
+    description = "Wrapper library for F1 data and telemetry API with additional data processing capabilities";
+    homepage = "https://github.com/theOehrly/Fast-F1";
+    license = licenses.mit;
+    maintainers = [ maintainers.malo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df0ecd42b08b..029675349a19 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3614,6 +3614,8 @@ self: super: with self; {
 
   faster-whisper = callPackage ../development/python-modules/faster-whisper { };
 
+  fastf1 = callPackage ../development/python-modules/fastf1 { };
+
   fastimport = callPackage ../development/python-modules/fastimport { };
 
   fastjet = toPythonModule (pkgs.fastjet.override {
