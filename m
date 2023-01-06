From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.lookatme: reintroduce at 2.5.0
Date: Fri, 06 Jan 2023 12:43:53 +0000
Message-ID: <209302.patch.ede36ed4df56@nixpkgs.nixlore.dev>
In-Reply-To: <209302@nixpkgs.nixlore.dev>
References: <209302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209302/commits/ede36ed4df5664636ef13a3786f0698284b951cc
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lookatme/default.nix       | 109 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 113 insertions(+)
 create mode 100644 pkgs/development/python-modules/lookatme/default.nix

diff --git a/pkgs/development/python-modules/lookatme/default.nix b/pkgs/development/python-modules/lookatme/default.nix
new file mode 100644
index 000000000000..504205cab93b
--- /dev/null
+++ b/pkgs/development/python-modules/lookatme/default.nix
@@ -0,0 +1,109 @@
+{ lib
+, python3
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, setuptools
+, click
+, pygments
+, urwid
+, pytest-mock
+, pytestCheckHook
+, six
+}:
+
+let
+  python3_ = python3.override {
+    packageOverrides = self: super: {
+      # Requires marshmallow<4,>=3.17.0
+      # Currently marshmallow is version 3.16.0 in nixpkgs
+      # Update of marshmallow to 3.19.0 breaks a bunch of other stuff
+      marshmallow = super.marshmallow.overridePythonAttrs (oldAttrs: rec {
+        name = "${oldAttrs.pname}-${version}";
+        version = "3.19.0";
+        src = fetchFromGitHub {
+          owner = "marshmallow-code";
+          repo = "marshmallow";
+          rev = "refs/tags/${version}";
+          sha256 = "sha256-b1brLHM48t45bwUXk7QreLLmvTzU0sX7Uoc1ZAgGkrE=";
+        };
+      });
+      # Requires mistune>=0.8,<1
+      mistune = super.mistune.overridePythonAttrs (oldAttrs: rec {
+        name = "${oldAttrs.pname}-${version}";
+        version = "0.8.4";
+        src = fetchFromGitHub {
+          owner = "lepture";
+          repo = "mistune";
+          rev = "refs/tags/v${version}";
+          sha256 = "sha256-H9L2cJZVWvcbcWAF8ZMLGJGE7DO1h2wNZCbeFA02p7g=";
+        };
+      });
+      # Requires PyYAML>=5,<6
+      pyyaml = super.pyyaml.overridePythonAttrs (oldAttrs: rec {
+        name = "${oldAttrs.pname}-${version}";
+        version = "5.4.1.1";
+        src = fetchFromGitHub {
+          owner = "yaml";
+          repo = "pyyaml";
+          rev = "refs/tags/${version}";
+          sha256 = "sha256-qLdAMqoyEXRIqcNuHBBtST8GWh5gmx5fBU/q3f4zaOw=";
+        };
+        checkPhase = ''
+          runHook preCheck
+          PYTHONPATH="tests/lib3:$PYTHONPATH" ${self.python.interpreter} -m test_all
+          runHook postCheck
+        '';
+      });
+    };
+  };
+in
+with python3_.pkgs;
+buildPythonPackage rec {
+  pname = "lookatme";
+  version = "2.5.0";
+  format = "setuptools";
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "d0c-s4vage";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-mn28OLIlxk97aDow1dTBsMRxVTkCqVeiAtrlyh8zJTg=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    click
+    marshmallow
+    mistune
+    pygments
+    pyyaml
+    urwid
+  ];
+
+  pythonImportsCheck = [ "lookatme" ];
+
+  checkInputs = [
+    pytest-mock
+    pytestCheckHook
+    six
+  ];
+
+  # Tutorial added with recent version; tests are still flaky so let's disable them for now
+  disabledTests = [
+    "test_tutorial_basic"
+    "test_tutor"
+  ];
+
+  meta = with lib; {
+    description = "Interactive, extensible, terminal-based markdown presentation tool";
+    homepage = "https://lookatme.readthedocs.io/en/v${version}/";
+    changelog = "https://github.com/d0c-s4vage/lookatme/releases/tag/v${version}";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ ameer totoroot ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d26ccb74c05..d64b4d623907 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8790,6 +8790,8 @@ with pkgs;
 
   lolcat = callPackage ../tools/misc/lolcat { };
 
+  lookatme = python3Packages.callPackage ../development/python-modules/lookatme { };
+
   lottieconverter = callPackage ../tools/misc/lottieconverter { };
 
   loudgain = callPackage ../tools/audio/loudgain/default.nix { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b6aaa8a203bd..6085685aeda2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5466,6 +5466,8 @@ self: super: with self; {
 
   lomond = callPackage ../development/python-modules/lomond { };
 
+  lookatme = callPackage ../development/python-modules/lookatme { };
+
   loopy = callPackage ../development/python-modules/loopy { };
 
   losant-rest = callPackage ../development/python-modules/losant-rest { };
