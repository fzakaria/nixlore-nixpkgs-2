From: "Lorenz Brun" <lorenz@brun.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cc2538-bsl: init at unstable-2022-08-03
Date: Thu, 16 Mar 2023 00:04:04 +0000
Message-ID: <221394.patch.0f1a5c386019@nixpkgs.nixlore.dev>
In-Reply-To: <221394@nixpkgs.nixlore.dev>
References: <221394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221394/commits/0f1a5c386019f415d4183163ee0b2e9a42d5492f
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds cc2538-bsl which performs firmware upgrades on TI SimpleLink
series wireless microcontroller over the serial port.

No releases since 2016 but hundreds of commit since then, so using a
master commit.
---
 pkgs/tools/misc/cc2538-bsl/default.nix | 39 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/tools/misc/cc2538-bsl/default.nix

diff --git a/pkgs/tools/misc/cc2538-bsl/default.nix b/pkgs/tools/misc/cc2538-bsl/default.nix
new file mode 100644
index 000000000000..ffbda78cf501
--- /dev/null
+++ b/pkgs/tools/misc/cc2538-bsl/default.nix
@@ -0,0 +1,39 @@
+{ lib, fetchFromGitHub, python3Packages }:
+
+python3Packages.buildPythonPackage rec {
+  pname = "cc2538-bsl";
+  version = "unstable-2022-08-03";
+  setuptoolsVersion = "0.1.dev0+g${lib.substring 0 7 src.rev}";
+
+  src = fetchFromGitHub rec {
+    owner = "JelmerT";
+    repo = pname;
+    rev = "538ea0deb99530e28fdf1b454e9c9d79d85a3970";
+    hash = "sha256-fPY12kValxbJORi9xNyxzwkGpD9F9u3M1+aa9IlSiaE=";
+  };
+
+  nativeBuildInputs = [ python3Packages.setuptools-scm ];
+
+  propagatedBuildInputs = with python3Packages; [
+    intelhex
+    pyserial
+    python-magic
+  ];
+
+  preBuild = ''
+    export SETUPTOOLS_SCM_PRETEND_VERSION="${setuptoolsVersion}"
+  '';
+
+  postInstall = ''
+    # Remove .py from binary
+    mv $out/bin/cc2538-bsl.py $out/bin/cc2538-bsl
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/JelmerT/cc2538-bsl";
+    description = "Flash TI SimpleLink chips (CC2538, CC13xx, CC26xx) over serial";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ lorenz ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ce382334eff..34b3752286ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6209,6 +6209,8 @@ with pkgs;
 
   cask-server = libsForQt5.callPackage ../applications/misc/cask-server { };
 
+  cc2538-bsl = callPackage ../tools/misc/cc2538-bsl { };
+
   code-browser-qt = libsForQt5.callPackage ../applications/editors/code-browser { withQt = true; };
   code-browser-gtk2 = callPackage ../applications/editors/code-browser { withGtk2 = true; };
   code-browser-gtk = callPackage ../applications/editors/code-browser { withGtk3 = true; };
