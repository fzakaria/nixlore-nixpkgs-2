From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] litex-boards: init at 2023.04
Date: Wed, 14 Jun 2023 00:32:55 +0000
Message-ID: <237658.patch.b316d4fcf24b@nixpkgs.nixlore.dev>
In-Reply-To: <237658@nixpkgs.nixlore.dev>
References: <237658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237658/commits/b316d4fcf24b54426ad853dd16a48cfc7edd325d
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/litex-boards/default.nix   | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/litex-boards/default.nix

diff --git a/pkgs/development/python-modules/litex-boards/default.nix b/pkgs/development/python-modules/litex-boards/default.nix
new file mode 100644
index 000000000000..a1a2cb3602eb
--- /dev/null
+++ b/pkgs/development/python-modules/litex-boards/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, migen
+, litex
+}:
+
+buildPythonPackage rec {
+  pname = "litex-boards";
+  version = "2023.04";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "litex-hub";
+    repo = "litex-boards";
+    rev = version;
+    hash = "sha256-4gG3vvqnVXNfB7FtOeI9EPD/E8biREM5WKuYnSSBELc=";
+  };
+
+  # VexRiscV CPU is needed.
+  nativeCheckInputs = [ migen litex ];
+
+  pythonImportsCheck = [ "litex_boards" ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "LiteX boards files";
+    homepage = "https://github.com/litex-hub/litex-boards";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ raitobezarius ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2b07cd8f2f6c..94a78cce6890 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6239,6 +6239,8 @@ self: super: with self; {
 
   litex = callPackage ../development/python-modules/litex { };
 
+  litex-boards = callPackage ../development/python-modules/litex-boards { };
+
   mike = callPackage ../development/python-modules/mike { };
 
   milc = callPackage ../development/python-modules/milc { };
