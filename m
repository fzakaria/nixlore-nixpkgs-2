From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qrplatba: init at 1.1.0
Date: Wed, 19 Apr 2023 07:33:36 +0000
Message-ID: <227017.patch.05d623e5ecd3@nixpkgs.nixlore.dev>
In-Reply-To: <227017@nixpkgs.nixlore.dev>
References: <227017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227017/commits/05d623e5ecd38a5daddcba7c8c3c41e7019c0992
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qrplatba/default.nix       | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/qrplatba/default.nix

diff --git a/pkgs/development/python-modules/qrplatba/default.nix b/pkgs/development/python-modules/qrplatba/default.nix
new file mode 100644
index 000000000000..01e8e3c608a4
--- /dev/null
+++ b/pkgs/development/python-modules/qrplatba/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+, poetry-core
+, qrcode
+}:
+
+buildPythonPackage rec {
+  pname = "qrplatba";
+  version = "1.1.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "ViktorStiskala";
+    repo = "python-qrplatba";
+    rev = version;
+    hash = "sha256-6CUQxQsuTvoYGh5R5RrYIEcbovkBsRir535CD1oKugM=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    qrcode
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "QR platba SVG QR code generator";
+    homepage = "https://qr-platba.cz/pro-vyvojare";
+    changelog = "https://github.com/ViktorStiskala/python-qrplatba/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ natsukium ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a63f8797aacc..f5dd25a5ec47 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10021,6 +10021,8 @@ self: super: with self; {
 
   qreactor = callPackage ../development/python-modules/qreactor { };
 
+  qrplatba = callPackage ../development/python-modules/qrplatba { };
+
   qscintilla-qt4 = callPackage ../development/python-modules/qscintilla-qt4 { };
 
   qscintilla-qt5 = pkgs.libsForQt5.callPackage ../development/python-modules/qscintilla-qt5 {
