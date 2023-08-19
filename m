From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ufbt: init at 0.2.4.3
Date: Sat, 19 Aug 2023 03:35:03 +0000
Message-ID: <250092.patch.c54bfde21578@nixpkgs.nixlore.dev>
In-Reply-To: <250092@nixpkgs.nixlore.dev>
References: <250092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250092/commits/c54bfde215781f3ab528f26986b3b7d5bf718d81
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/ufbt/default.nix     | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/ufbt/default.nix

diff --git a/pkgs/development/tools/build-managers/ufbt/default.nix b/pkgs/development/tools/build-managers/ufbt/default.nix
new file mode 100644
index 000000000000..1723a9877ff7
--- /dev/null
+++ b/pkgs/development/tools/build-managers/ufbt/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonApplication
+, fetchFromGitHub
+, setuptools
+}:
+
+buildPythonApplication rec {
+  pname = "ufbt";
+  version = "0.2.4.3";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "flipperdevices";
+    repo = "flipperzero-ufbt";
+    rev = "v${version}";
+    hash = "sha256-gnSuwCRj8PFCuhEUP/B4YIjcLlY29527WWmjQQw7RkQ=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  meta = with lib; {
+    description = "Compact tool for building and debugging applications for Flipper Zero";
+    homepage = "https://github.com/flipperdevices/flipperzero-ufbt";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ emilytrau ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9ab55887651e..df78862d4194 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20233,6 +20233,8 @@ with pkgs;
 
   uefi-firmware-parser = callPackage ../development/tools/analysis/uefi-firmware-parser { };
 
+  ufbt = python3Packages.callPackage ../development/tools/build-managers/ufbt { };
+
   uhd3_5 = callPackage ../applications/radio/uhd/3.5.nix { };
   uhd = callPackage ../applications/radio/uhd { };
 
