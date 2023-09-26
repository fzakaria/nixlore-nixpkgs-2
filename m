From: "Pavel Sobolev" <paveloom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vocabsieve: init at 0.11.0
Date: Tue, 26 Sep 2023 12:49:16 +0000
Message-ID: <257444.patch.575ce6de790c@nixpkgs.nixlore.dev>
In-Reply-To: <257444@nixpkgs.nixlore.dev>
References: <257444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257444/commits/575ce6de790cbe0a1e96b4968004709eb8bdced6
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/vocabsieve/package.nix | 67 ++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/vo/vocabsieve/package.nix

diff --git a/pkgs/by-name/vo/vocabsieve/package.nix b/pkgs/by-name/vo/vocabsieve/package.nix
new file mode 100644
index 000000000000..d7f9ac633a22
--- /dev/null
+++ b/pkgs/by-name/vo/vocabsieve/package.nix
@@ -0,0 +1,67 @@
+{ lib
+, python3
+, fetchFromGitHub
+
+, gst_all_1
+, qt5
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "vocabsieve";
+  version = "0.11.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "FreeLanguageTools";
+    repo = "vocabsieve";
+    rev = "v${version}";
+    hash = "sha256-7POxaMo37brZes1dz/bteGYN9MIkhVPiRIDMBPxw39A=";
+  };
+
+  nativeBuildInputs = [
+    gst_all_1.gst-libav
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-vaapi
+    gst_all_1.gstreamer
+    python3.pkgs.setuptools
+    qt5.wrapQtAppsHook
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    beautifulsoup4
+    bidict
+    ebooklib
+    flask
+    flask-sqlalchemy
+    lxml
+    markdown
+    markdownify
+    mobi
+    packaging
+    pymorphy3
+    pyqtdarktheme
+    (pyqtgraph.override { pyqt5 = pyqt5_with_qtmultimedia; })
+    pystardict
+    pysubs2
+    readmdict
+    requests
+    sentence-splitter
+    simplemma
+    slpp
+    typing-extensions
+  ];
+
+  postFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+    makeWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
+  '';
+
+  meta = with lib; {
+    description = "Simple sentence mining tool for language learning";
+    homepage = "https://github.com/FreeLanguageTools/vocabsieve";
+    license = licenses.gpl3Plus;
+    mainProgram = "vocabsieve";
+    maintainers = with maintainers; [ paveloom ];
+  };
+}
