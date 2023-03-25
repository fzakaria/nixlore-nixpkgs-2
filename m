From: "stevan" <stevan@dedovic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python310Packages.plotink: init at 1.8.0
Date: Sat, 25 Mar 2023 09:48:27 +0000
Message-ID: <223031.patch.cd05634f6fb0@nixpkgs.nixlore.dev>
In-Reply-To: <223031@nixpkgs.nixlore.dev>
References: <223031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223031/commits/cd05634f6fb0216a9a399ea75dd04c38c6f7b1be
X-GitHub-Login: sdedovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/plotink/default.nix        | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/plotink/default.nix

diff --git a/pkgs/development/python-modules/plotink/default.nix b/pkgs/development/python-modules/plotink/default.nix
new file mode 100644
index 000000000000..768b63b7cd89
--- /dev/null
+++ b/pkgs/development/python-modules/plotink/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, ink-extensions
+, packaging
+, pyserial
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  version = "1.8.0";
+  pname = "plotink";
+
+  src = fetchFromGitHub {
+    owner = "evil-mad";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-ylaNkG4TB4WlxPUFVh9G30o29Vui/2TNn4bBmdRkLog=";
+  };
+
+  propagatedBuildInputs = [
+    ink-extensions
+    packaging
+    pyserial
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+  disabledTests = [
+    # depends on environment variables or special file on disk
+    "test_plot_utils.py"
+  ];
+  pythonImportsCheck = [ "plotink" ];
+
+  meta = with lib; {
+    description = "Python helper routines for driving AxiDraw, EggBot, WaterColorBot, and similar plotter-based machines";
+    homepage = "https://github.com/evil-mad/plotink";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sdedovic ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 10ad4c4ecb9c..ea022c070944 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9304,6 +9304,8 @@ self: super: with self; {
 
   plotext = callPackage ../development/python-modules/plotext { };
 
+  plotink = callPackage ../development/python-modules/plotink { };
+
   plotly = callPackage ../development/python-modules/plotly { };
 
   plotnine = callPackage ../development/python-modules/plotnine { };
