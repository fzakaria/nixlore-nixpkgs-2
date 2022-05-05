From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.whispers: build as package
Date: Thu, 05 May 2022 15:26:32 +0000
Message-ID: <171673.patch.05cfbf0a5526@nixpkgs.nixlore.dev>
In-Reply-To: <171673@nixpkgs.nixlore.dev>
References: <171673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171673/commits/05cfbf0a55261ab711a385876ee057a0eb3586f5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/whispers/default.nix       | 65 +++++++++++++++++++
 pkgs/tools/security/whispers/default.nix      | 52 ---------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 68 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/development/python-modules/whispers/default.nix
 delete mode 100644 pkgs/tools/security/whispers/default.nix

diff --git a/pkgs/development/python-modules/whispers/default.nix b/pkgs/development/python-modules/whispers/default.nix
new file mode 100644
index 000000000000..02a1b050f914
--- /dev/null
+++ b/pkgs/development/python-modules/whispers/default.nix
@@ -0,0 +1,65 @@
+{ lib
+, astroid
+, beautifulsoup4
+, buildPythonPackage
+, fetchFromGitHub
+, jproperties
+, luhn
+, lxml
+, pytest-mock
+, pytestCheckHook
+, python-Levenshtein
+, pythonOlder
+, pyyaml
+}:
+
+buildPythonPackage rec {
+  pname = "whispers";
+  version = "1.5.3";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "Skyscanner";
+    repo = pname;
+    rev = version;
+    hash = "sha256-jruUGyoZCyMu015QKtlvfx5WRMfxo/eYUue9wUIWb6o=";
+  };
+
+  propagatedBuildInputs = [
+    astroid
+    beautifulsoup4
+    jproperties
+    luhn
+    lxml
+    python-Levenshtein
+    pyyaml
+  ];
+
+  checkInputs = [
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace '"pytest-runner"' ""
+  '';
+
+  preCheck = ''
+    # Some tests need the binary available in PATH
+    export PATH=$out/bin:$PATH
+  '';
+
+  pythonImportsCheck = [
+    "whispers"
+  ];
+
+  meta = with lib; {
+    description = "Tool to identify hardcoded secrets in static structured text";
+    homepage = "https://github.com/Skyscanner/whispers";
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/tools/security/whispers/default.nix b/pkgs/tools/security/whispers/default.nix
deleted file mode 100644
index 07c1f1e707e4..000000000000
--- a/pkgs/tools/security/whispers/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib
-, fetchFromGitHub
-, python3
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "whispers";
-  version = "1.5.3";
-
-  src = fetchFromGitHub {
-    owner = "Skyscanner";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-jruUGyoZCyMu015QKtlvfx5WRMfxo/eYUue9wUIWb6o=";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [
-    astroid
-    beautifulsoup4
-    jproperties
-    luhn
-    lxml
-    python-Levenshtein
-    pyyaml
-  ];
-
-  checkInputs = with python3.pkgs; [
-    pytest-mock
-    pytestCheckHook
-  ];
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace '"pytest-runner"' ""
-  '';
-
-  preCheck = ''
-    # Some tests need the binary available in PATH
-    export PATH=$out/bin:$PATH
-  '';
-
-  pythonImportsCheck = [
-    "whispers"
-  ];
-
-  meta = with lib; {
-    description = "Tool to identify hardcoded secrets in static structured text";
-    homepage = "https://github.com/Skyscanner/whispers";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5aca0f5950a7..c95c4630db06 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30386,7 +30386,7 @@ with pkgs;
 
   wafw00f = callPackage ../tools/security/wafw00f { };
 
-  whispers = callPackage ../tools/security/whispers { };
+  whispers = with python3Packages; toPythonApplication whispers;
 
   waon = callPackage ../applications/audio/waon { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 16c87e27223f..44fdd3e38db8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10897,6 +10897,8 @@ in {
 
   whisper = callPackage ../development/python-modules/whisper { };
 
+  whispers = callPackage ../development/python-modules/whispers { };
+
   whitenoise = callPackage ../development/python-modules/whitenoise { };
 
   whodap = callPackage ../development/python-modules/whodap { };
