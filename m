From: "Alexis Praga" <alexis.praga@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] multiqc: init at 1.15.
Date: Tue, 15 Aug 2023 12:32:34 +0000
Message-ID: <249329.patch.6514df512373@nixpkgs.nixlore.dev>
In-Reply-To: <249329@nixpkgs.nixlore.dev>
References: <249329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249329/commits/6514df5123732279cb1c4a8cc5cfe13fa3380823
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spectra and pyaml-env have been added as
dependencies in previous commits.
---
 pkgs/by-name/mu/multiqc/package.nix | 57 +++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/mu/multiqc/package.nix

diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
new file mode 100644
index 000000000000..38036850c39a
--- /dev/null
+++ b/pkgs/by-name/mu/multiqc/package.nix
@@ -0,0 +1,57 @@
+{ lib, python3Packages, fetchPypi, fetchFromGitHub }:
+
+let
+  test-data = fetchFromGitHub {
+    owner = "MultiQC";
+    repo = "test-data";
+    rev = "d3e5dc356ef25011287f1ba65605d2ef82bb84e5";
+    hash = "sha256-jNom8oMww34xkDqJPdhMTnX7DdPTjesfnVUuCZ2Tz1Q=";
+  };
+in python3Packages.buildPythonApplication rec {
+  version = "1.21";
+  pname = "multiqc";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-Y7yH4lHb94jcyKReWEguoJsm0FlXv1DHfGhNXwlypJU=";
+  };
+
+  # Specify dependencies
+  propagatedBuildInputs = with python3Packages; [
+    click
+    coloredlogs
+    future
+    jinja2
+    lzstring
+    markdown
+    matplotlib
+    networkx
+    numpy
+    plotly
+    pyyaml
+    requests
+    rich
+    rich-click
+    simplejson
+    spectra
+  ];
+
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
+  # requires additional data
+  pytestFlagsArray = [ "${test-data}" ];
+
+  nativeBuildInputs = with python3Packages; [ importlib-metadata pyaml-env ];
+
+  # html_ids not found
+  disabledTests = [ "test_sample_name_cleaning.py" ];
+
+  meta = with lib; {
+    mainProgram = "multiqc";
+    description =
+      "Create a single report with interactive plots for multiple bioinformatics analyses across many samples.";
+    homepage = "https://multiqc.info/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ apraga ];
+  };
+}
