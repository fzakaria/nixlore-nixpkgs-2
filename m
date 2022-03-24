From: "Stefan Wiehler" <me@sephalon.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicost: init at 1.1.15
Date: Thu, 24 Mar 2022 18:15:13 +0000
Message-ID: <165666.patch.4fe96125c92f@nixpkgs.nixlore.dev>
In-Reply-To: <165666@nixpkgs.nixlore.dev>
References: <165666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165666/commits/4fe96125c92f1b697ab9b6768b6ab54a6d49f793
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/kicost/default.nix    | 35 +++++++++++++++++++
 .../kicost-digikey-api-v3/default.nix         | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/python-packages.nix            |  2 ++
 4 files changed, 74 insertions(+)
 create mode 100644 pkgs/applications/science/electronics/kicost/default.nix
 create mode 100644 pkgs/development/python-modules/kicost-digikey-api-v3/default.nix

diff --git a/pkgs/applications/science/electronics/kicost/default.nix b/pkgs/applications/science/electronics/kicost/default.nix
new file mode 100644
index 000000000000..0823d16de89c
--- /dev/null
+++ b/pkgs/applications/science/electronics/kicost/default.nix
@@ -0,0 +1,35 @@
+{ lib, python3 }:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "kicost";
+  version = "1.1.15";
+
+  src = python3.pkgs.fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-JPwhE3qew0DzBHVfVuQyW5tLJE6QNBE2P2x34WDSaUc=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    beautifulsoup4
+    lxml
+    XlsxWriter
+    tqdm
+    requests
+    validators
+    wxPython_4_1
+    colorama
+    pyyaml
+    kicost-digikey-api-v3
+  ];
+
+  # Test artifacts missing in source distribution
+  doCheck = false;
+  pythonImportsCheck = [ "kicost" ];
+
+  meta = with lib; {
+    description = "Build cost spreadsheet for a KiCad project";
+    homepage = "https://hildogjr.github.io/KiCost";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sephalon ];
+  };
+}
diff --git a/pkgs/development/python-modules/kicost-digikey-api-v3/default.nix b/pkgs/development/python-modules/kicost-digikey-api-v3/default.nix
new file mode 100644
index 000000000000..29d951ab5a41
--- /dev/null
+++ b/pkgs/development/python-modules/kicost-digikey-api-v3/default.nix
@@ -0,0 +1,35 @@
+{ lib, buildPythonPackage, fetchPypi, pytestCheckHook, inflection, requests
+, urllib3, six, certifi, pyopenssl, tldextract, python-dateutil }:
+
+buildPythonPackage rec {
+  pname = "kicost-digikey-api-v3";
+  version = "0.1.2";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "kicost_digikey_api_v3";
+    sha256 = "sha256-tOHiv1CbcfCgWjqZ29DchAfxVgemKZviEbHVZA34ZAw=";
+  };
+
+  propagatedBuildInputs = [
+    inflection
+    requests
+    urllib3
+    six
+    certifi
+    pyopenssl
+    tldextract
+    python-dateutil
+  ];
+
+  # Tests missing in source distribution
+  doCheck = false;
+  pythonImportsCheck = [ "kicost_digikey_api_v3" ];
+
+  meta = with lib; {
+    description = "KiCost plugin for the Digikey PartSearch API";
+    homepage = "https://github.com/set-soft/kicost-digikey-api-v3";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ sephalon ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3c9cdee4394..7166a8131891 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36215,6 +36215,8 @@ with pkgs;
     with3d = false;
   };
 
+  kicost = callPackage ../applications/science/electronics/kicost { };
+
   librepcb = libsForQt5.callPackage ../applications/science/electronics/librepcb { };
 
   ngspice = callPackage ../applications/science/electronics/ngspice { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 405b9de1c9db..9de7f8f75494 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5052,6 +5052,8 @@ self: super: with self; {
     python3 = python;
   }).src;
 
+  kicost-digikey-api-v3 = callPackage ../development/python-modules/kicost-digikey-api-v3 { };
+
   kinparse = callPackage ../development/python-modules/kinparse { };
 
   kiss-headers = callPackage ../development/python-modules/kiss-headers { };
