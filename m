From: "Wanja Zaeske" <wanja.zaeske@dlr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solo-python: 0.0.31 -> 0.1.1
Date: Mon, 11 Jul 2022 18:03:07 +0000
Message-ID: <181142.patch.cf3f70c03dea@nixpkgs.nixlore.dev>
In-Reply-To: <181142@nixpkgs.nixlore.dev>
References: <181142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181142/commits/cf3f70c03dea453adfc24aae2838b0aa1d21cb66
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this also renames `solo-python` to `solo1-cli`
---
 .../python-modules/solo-python/default.nix    | 62 ----------------
 .../python-modules/solo1-cli/default.nix      | 70 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 72 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/development/python-modules/solo-python/default.nix
 create mode 100644 pkgs/development/python-modules/solo1-cli/default.nix

diff --git a/pkgs/development/python-modules/solo-python/default.nix b/pkgs/development/python-modules/solo-python/default.nix
deleted file mode 100644
index 4e4a807729cf..000000000000
--- a/pkgs/development/python-modules/solo-python/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, pythonOlder
-, click
-, cryptography
-, ecdsa
-, fido2
-, intelhex
-, pyserial
-, pyusb
-, requests
-}:
-
- buildPythonPackage rec {
-  pname = "solo-python";
-  version = "0.0.31";
-  format = "flit";
-
-  disabled = pythonOlder "3.6";
-
-  src = fetchFromGitHub {
-    owner = "solokeys";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-OguAHeNpom+zthREzdhejy5HJUIumrtwB0WJAwUNiSA=";
-  };
-
-  patchPhase = ''
-    sed -i '/fido2/c\"fido2",' pyproject.toml
-  '';
-
-  propagatedBuildInputs = [
-    click
-    cryptography
-    ecdsa
-    fido2
-    intelhex
-    pyserial
-    pyusb
-    requests
-  ];
-
-  preBuild = ''
-    export HOME=$TMPDIR
-  '';
-
-  pythonImportsCheck = [
-    "solo"
-    "solo.cli"
-    "solo.commands"
-    "solo.fido2"
-    "solo.operations"
-  ];
-
-  meta = with lib; {
-    description = "Python tool and library for SoloKeys";
-    homepage = "https://github.com/solokeys/solo-python";
-    maintainers = with maintainers; [ wucke13 ];
-    license = with licenses; [ asl20 mit ];
-  };
-}
diff --git a/pkgs/development/python-modules/solo1-cli/default.nix b/pkgs/development/python-modules/solo1-cli/default.nix
new file mode 100644
index 000000000000..f4c1bfcfed3d
--- /dev/null
+++ b/pkgs/development/python-modules/solo1-cli/default.nix
@@ -0,0 +1,70 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, fetchPypi
+, pythonOlder
+, click
+, cryptography
+, ecdsa
+, fido2
+, intelhex
+, pyserial
+, pyusb
+, requests
+}:
+
+let
+  # TODO remove this once https://github.com/solokeys/solo1-cli/issues/157 is addressed
+  fido2-old = fido2.overrideAttrs (x: rec {
+    version = "0.9.3";
+    src = fetchPypi {
+      inherit (x) pname;
+      inherit version;
+      sha256 = "sha256-tF6JphCc/Lfxu1E3dqotZAjpXEgi+DolORi5RAg0Zuw=";
+    };
+  });
+in
+buildPythonPackage rec {
+  pname = "solo1-cli";
+  version = "0.1.1";
+  format = "flit";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "solokeys";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-XVPYr7JwxeZfZ68+vQ7a7MNiAfJ2bvMbM3R1ryVJ+OU=";
+  };
+
+  propagatedBuildInputs = [
+    click
+    cryptography
+    ecdsa
+    fido2-old
+    intelhex
+    pyserial
+    pyusb
+    requests
+  ];
+
+  preBuild = ''
+    export HOME=$TMPDIR
+  '';
+
+  pythonImportsCheck = [
+    "solo"
+    "solo.cli"
+    "solo.commands"
+    "solo.fido2"
+    "solo.operations"
+  ];
+
+  meta = with lib; {
+    description = "Python tool and library for SoloKeys";
+    homepage = "https://github.com/solokeys/solo-python";
+    maintainers = with maintainers; [ wucke13 ];
+    license = with licenses; [ asl20 mit ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 6f9f6accd927..dae2915ca13e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -152,6 +152,7 @@ mapAliases ({
   pytestrunner = pytest-runner; # added 2021-01-04
   python-igraph = igraph; # added 2021-11-11
   python-lz4 = lz4; # added 2018-06-01
+  solo-python = solo1-cli; # added 2022-07-11
   python_magic = python-magic; # added 2022-05-07
   python_mimeparse = python-mimeparse; # added 2021-10-31
   python-language-server = throw "python-language-server is no longer maintained, use the python-lsp-server community fork instead."; # Added 2022-08-03
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb4600bcaaec..789726cf688b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10276,7 +10276,7 @@ in {
 
   solc-select = callPackage ../development/python-modules/solc-select { };
 
-  solo-python = disabledIf (!pythonAtLeast "3.6") (callPackage ../development/python-modules/solo-python { });
+  solo1-cli = disabledIf (!pythonAtLeast "3.6") (callPackage ../development/python-modules/solo1-cli { });
 
   somajo = callPackage ../development/python-modules/somajo { };
 
