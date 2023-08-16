From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] textual-paint: init at 0.1.0
Date: Wed, 16 Aug 2023 21:10:07 +0000
Message-ID: <249623.patch.7cd096dbc5a5@nixpkgs.nixlore.dev>
In-Reply-To: <249623@nixpkgs.nixlore.dev>
References: <249623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249623/commits/7cd096dbc5a582543fc6f7a4c25f5d527153dc14
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/1j01/textual-paint
---
 .../graphics/textual-paint/default.nix        | 79 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/applications/graphics/textual-paint/default.nix

diff --git a/pkgs/applications/graphics/textual-paint/default.nix b/pkgs/applications/graphics/textual-paint/default.nix
new file mode 100644
index 000000000000..89d94d6f4c7e
--- /dev/null
+++ b/pkgs/applications/graphics/textual-paint/default.nix
@@ -0,0 +1,79 @@
+{ lib
+, python3
+, fetchFromGitHub
+, fetchPypi
+, fetchpatch
+}:
+
+let
+  python = python3.override {
+    packageOverrides = _: super: {
+      pillow = super.pillow.overridePythonAttrs rec {
+        version = "9.5.0";
+        format = "pyproject";
+
+        src = fetchPypi {
+          pname = "Pillow";
+          inherit version;
+          hash = "sha256-v1SEedM2cm16Ds6252fhefveN4M65CeUYCYxoHDWMPE=";
+        };
+
+        patches = [
+          # fix type handling for include and lib directories
+          (fetchpatch {
+            url = "https://github.com/python-pillow/Pillow/commit/0ec0a89ead648793812e11739e2a5d70738c6be5.patch";
+            hash = "sha256-m5R5fLflnbJXbRxFlTjT2X3nKdC05tippMoJUDsJmy0=";
+          })
+        ];
+      };
+
+      textual = super.textual.overridePythonAttrs rec {
+        version = "0.27.0";
+
+        src = fetchFromGitHub {
+          owner = "Textualize";
+          repo = "textual";
+          rev = "v${version}";
+          hash = "sha256-ag+sJFprYW3IpH+BiMR5eSRUFMBeVuOnF6GTTuXGBHw=";
+        };
+      };
+    };
+  };
+in
+
+python.pkgs.buildPythonApplication rec {
+  pname = "textual-paint";
+  version = "0.1.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "1j01";
+    repo = "textual-paint";
+    rev = "v${version}";
+    hash = "sha256-ubBWK4aoa9+wyUED7CmWwjknWsWauR/mkurDgkKDiY8=";
+  };
+
+  nativeBuildInputs = [
+    python.pkgs.setuptools
+    python.pkgs.wheel
+  ];
+
+  propagatedBuildInputs = with python.pkgs; [
+    pillow
+    pyfiglet
+    pyperclip
+    rich
+    stransi
+    textual
+  ];
+
+  pythonImportsCheck = [ "textual_paint" ];
+
+  meta = with lib; {
+    description = "A TUI image editor inspired by MS Paint";
+    homepage = "https://github.com/1j01/textual-paint";
+    license = licenses.mit;
+    maintainers = with maintainers; [ figsoda ];
+    mainProgram = "textual-paint";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6b5a8bf8e3f..394bf9a5bf58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35599,6 +35599,8 @@ with pkgs;
 
   tev = callPackage ../applications/graphics/tev { };
 
+  textual-paint = callPackage ../applications/graphics/textual-paint { };
+
   themechanger = callPackage ../applications/misc/themechanger { };
 
   thinkingRock = callPackage ../applications/misc/thinking-rock { };
