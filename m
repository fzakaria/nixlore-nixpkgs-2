From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ueforth: init
Date: Tue, 16 Nov 2021 12:03:54 +0000
Message-ID: <146235.patch.bd0ee00e2008@nixpkgs.nixlore.dev>
In-Reply-To: <146235@nixpkgs.nixlore.dev>
References: <146235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146235/commits/bd0ee00e20088c2714a6b586c4e23bd271be140f
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/ueforth/default.nix          | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/interpreters/ueforth/default.nix

diff --git a/pkgs/development/interpreters/ueforth/default.nix b/pkgs/development/interpreters/ueforth/default.nix
new file mode 100644
index 000000000000..25aeb4ea03e5
--- /dev/null
+++ b/pkgs/development/interpreters/ueforth/default.nix
@@ -0,0 +1,42 @@
+{ lib, stdenv, fetchFromGitHub
+, nodejs, python
+}:
+let
+  REVISION = "830e6b40d7d3a4c67302c65359c4989e2ff5a5de";
+in stdenv.mkDerivation {
+  name = "ueforth";
+  inherit REVISION;
+  src = fetchFromGitHub {
+    owner = "flagxor";
+    repo = "eforth";
+    rev = REVISION;
+    sha256 = "0xc5s3vyq3h5xjkvdxrq3fklg6pq1xsq7gy1p7aih937x4vcrlgh";
+  };
+
+  postUnpack = ''
+    sourceRoot=$sourceRoot/ueforth
+  '';
+
+  patchPhase = ''
+    sed -i 's_/usr/bin/env nodejs_${nodejs}/bin/node_' **/*.js
+    sed -i 's_/usr/bin/env python_${python}/bin/python_' **/*.py
+  '';
+
+  buildPhase = ''
+    make "REVISION=$REVISION" out/posix/ueforth
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share/ueforth
+    cp out/posix/ueforth $out/bin
+    cp -R common posix $out/share/ueforth/
+  '';
+
+  meta = {
+    description = "µEforth, an EForth inspired Forth bootstraped from a minimalist C kernel";
+    homepage = "https://github.com/flagxor/eforth/tree/main/ueforth";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d9ccc75f6eda..d0cd49dcb574 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15371,6 +15371,8 @@ with pkgs;
 
   uefi-firmware-parser = callPackage ../development/tools/analysis/uefi-firmware-parser { };
 
+  ueforth = callPackage ../development/interpreters/ueforth { };
+
   uhd3_5 = callPackage ../applications/radio/uhd/3.5.nix { };
   uhd = callPackage ../applications/radio/uhd {
     boost = boost17x;
