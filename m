From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] litespi: init at 2023.04
Date: Wed, 14 Jun 2023 00:32:58 +0000
Message-ID: <237658.patch.723497aba4cb@nixpkgs.nixlore.dev>
In-Reply-To: <237658@nixpkgs.nixlore.dev>
References: <237658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237658/commits/723497aba4cb4852328da69fdd8f5a74a5af7514
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/litespi/default.nix        | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/litespi/default.nix

diff --git a/pkgs/development/python-modules/litespi/default.nix b/pkgs/development/python-modules/litespi/default.nix
new file mode 100644
index 000000000000..fb8fb2547291
--- /dev/null
+++ b/pkgs/development/python-modules/litespi/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, migen
+, litex
+}:
+
+buildPythonPackage rec {
+  pname = "litespi";
+  version = "2023.04";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "litex-hub";
+    repo = "litespi";
+    rev = version;
+    hash = "sha256-q4I/ir7cQHAVcG+Qz3Zglk3iUwxzLQrCVZbCPTXugds=";
+  };
+
+  propagatedBuildInputs = [ migen litex ];
+
+  pythonImportsCheck = [ "litespi" ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Small footprint and configurable SPI core";
+    homepage = "https://github.com/litex-hub/litespi";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ raitobezarius ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 655940ef9d56..4bef0ba7bd50 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6241,6 +6241,8 @@ self: super: with self; {
 
   litex-boards = callPackage ../development/python-modules/litex-boards { };
 
+  litespi = callPackage ../development/python-modules/litespi { };
+
   pythondata-software-picolibc = callPackage ../development/python-modules/pythondata-software-picolibc { };
   pythondata-software-compiler_rt = callPackage ../development/python-modules/pythondata-software-compiler_rt { };
   mike = callPackage ../development/python-modules/mike { };
