From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.faraday: init at 0.0.1018.dev1438
Date: Fri, 29 Jul 2022 12:03:19 +0000
Message-ID: <183649.patch.600b886f15bf@nixpkgs.nixlore.dev>
In-Reply-To: <183649@nixpkgs.nixlore.dev>
References: <183649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183649/commits/600b886f15bfca0c7cb3e678a008098971604f13
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/faraday/default.nix        | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/faraday/default.nix

diff --git a/pkgs/development/python-modules/faraday/default.nix b/pkgs/development/python-modules/faraday/default.nix
new file mode 100644
index 000000000000..c107968a38e0
--- /dev/null
+++ b/pkgs/development/python-modules/faraday/default.nix
@@ -0,0 +1,58 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pbr
+, pyserial
+, pytest-flake8
+, click
+, markupsafe
+, flask-cors
+, pytestCheckHook
+, requests
+, enum34
+, aprslib
+, appdirs
+, configparser
+}:
+
+buildPythonPackage rec {
+  pname = "faraday";
+  version = "0.0.1018.dev1438";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-hQu44nPIEzQNA96fU0r8lCeLF6FddLeL68C4eAvXqsk=";
+  };
+
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace "enum34>=1.1.6" ""
+  '';
+
+  propagatedBuildInputs = [
+    pbr
+    pyserial
+  ];
+
+  checkInputs = [
+    appdirs
+    aprslib
+    click
+    configparser
+    enum34
+    flask-cors
+    markupsafe
+    pytestCheckHook
+    pytest-flake8
+    requests
+  ];
+
+  pythonImportsCheck = [ "faraday" ];
+
+  meta = with lib; {
+    description = "FaradayRF amateur radio open source software";
+    homepage = "https://github.com/FaradayRF/Faraday-Software";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dfa493883041..f4f00c22014e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2992,6 +2992,8 @@ in {
 
   falcon = callPackage ../development/python-modules/falcon { };
 
+  faraday = callPackage ../development/python-modules/faraday { };
+
   faraday-agent-parameters-types = callPackage ../development/python-modules/faraday-agent-parameters-types { };
 
   faraday-plugins = callPackage ../development/python-modules/faraday-plugins { };
