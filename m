From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python310Packages.timple: init at 0.1.6
Date: Mon, 31 Jul 2023 01:31:50 +0000
Message-ID: <246279.patch.c98fae01811b@nixpkgs.nixlore.dev>
In-Reply-To: <246279@nixpkgs.nixlore.dev>
References: <246279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246279/commits/c98fae01811b467cc244a9fe406297697a98880d
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/timple/default.nix         | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/timple/default.nix

diff --git a/pkgs/development/python-modules/timple/default.nix b/pkgs/development/python-modules/timple/default.nix
new file mode 100644
index 000000000000..19a3d0c40bd8
--- /dev/null
+++ b/pkgs/development/python-modules/timple/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, matplotlib
+, numpy
+, pytestCheckHook
+, pandas
+}:
+
+buildPythonPackage rec {
+  pname = "timple";
+  version = "0.1.6";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "theOehrly";
+    repo = "Timple";
+    rev = "v${version}";
+    hash = "sha256-9JcbxCl/N4Ak9gaB/YNleP01ayXcrmk8jy36IzqP9+E=";
+  };
+
+  propagatedBuildInputs = [ matplotlib numpy ];
+
+  pythonImportsCheck = [ "timple" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  checkInputs = [ pandas ];
+
+  disabledTests = [
+    # `baseline_images` directory for tests not included with `matplotlib` install.
+    "test_mpl_default_functionality"
+  ] ++ lib.optionals stdenv.isDarwin [
+    # "91889 Trace/BPT trap: 5" on `aarch64-darwin`
+    # "92311 Illegal instruction: 4" on `x86_64-darwin`.
+    "test_auto_timedelta_formatter"
+    "test_concise_timedelta_formatter"
+    "test_plot_pandas_nat"
+    "test_timdelta_formatter"
+  ];
+
+
+  meta = with lib; {
+    description = "Extended functionality for plotting timedelta-like values with Matplotlib";
+    homepage = "https://github.com/theOehrly/Timple";
+    license = licenses.mit;
+    maintainers = [ maintainers.malo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 292c65543f62..8f04817bebe3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12562,6 +12562,8 @@ self: super: with self; {
 
   thumborPexif = callPackage ../development/python-modules/thumborpexif { };
 
+  timple = callPackage ../development/python-modules/timple { };
+
   tkinter = callPackage ../development/python-modules/tkinter {
     py = python.override { x11Support=true; };
   };
