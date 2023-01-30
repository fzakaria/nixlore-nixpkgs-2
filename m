From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/61] pycdc: init at 2023-01-24
Date: Mon, 30 Jan 2023 10:02:41 +0000
Message-ID: <213532.patch.5f66045c57dd@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/5f66045c57dde583923546721bed9ca0929cebb2
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/pycdc/default.nix          | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/tools/analysis/pycdc/default.nix

diff --git a/pkgs/development/tools/analysis/pycdc/default.nix b/pkgs/development/tools/analysis/pycdc/default.nix
new file mode 100644
index 000000000000..fc3a1eca47b4
--- /dev/null
+++ b/pkgs/development/tools/analysis/pycdc/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, python3
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pycdc";
+  version = "2023-01-24";
+
+  src = fetchFromGitHub {
+    owner = "zrax";
+    repo = "pycdc";
+    # repo has no tags, use latest commit
+    rev = "a6de2209fcfce7374c01e398bd0764c76aa9eb40";
+    sha256 = "sha256-4GqtDtUyJ6bFXvdy1LyilW5LGpPzKEIpb+2GzW/ek0g=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    python3
+  ];
+
+  meta = with lib; {
+    description = "python bytecode disassembler and decompiler";
+    homepage = "https://github.com/zrax/pycdc";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ milahu ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f4627fcc0a19..fd39e4480577 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16353,6 +16353,8 @@ with pkgs;
   polyml56 = callPackage ../development/compilers/polyml/5.6.nix { };
   polyml57 = callPackage ../development/compilers/polyml/5.7.nix { };
 
+  pycdc = callPackage ../development/tools/analysis/pycdc { };
+
   # Python interpreters. All standard library modules are included except for tkinter, which is
   # available as `pythonPackages.tkinter` and can be used as any other Python package.
   # When switching these sets, please update docs at ../../doc/languages-frameworks/python.md
