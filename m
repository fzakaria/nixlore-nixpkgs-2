From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] djlint: init at 1.34.0
Date: Wed, 27 Sep 2023 06:33:44 +0000
Message-ID: <257565.patch.43b36418b957@nixpkgs.nixlore.dev>
In-Reply-To: <257565@nixpkgs.nixlore.dev>
References: <257565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257565/commits/43b36418b957313e60ecff4271937b0c6759a220
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djlint/package.nix | 46 ++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/dj/djlint/package.nix

diff --git a/pkgs/by-name/dj/djlint/package.nix b/pkgs/by-name/dj/djlint/package.nix
new file mode 100644
index 000000000000..4718d9287e00
--- /dev/null
+++ b/pkgs/by-name/dj/djlint/package.nix
@@ -0,0 +1,46 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "djlint";
+  version = "1.34.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Riverside-Healthcare";
+    repo = "djLint";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-iorlA8Ypkzw8NuzOZT5fV3zaqHgyg6ClgQn2VO32q0k=";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.poetry-core
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    click
+    colorama
+    cssbeautifier
+    html-tag-names
+    html-void-elements
+    jsbeautifier
+    json5
+    pathspec
+    pyyaml
+    regex
+    tomli
+    tqdm
+  ];
+
+  pythonImportsCheck = [ "djlint" ];
+
+  meta = with lib; {
+    description = "HTML Template Linter and Formatter";
+    homepage = "https://djLint.com";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ ocfox ];
+    mainProgram = "djlint";
+  };
+})
