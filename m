From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] LindeBuzoGrayStippling: init -> 1.0
Date: Thu, 18 Jun 2020 20:57:52 +0000
Message-ID: <91064.patch.c7143a5226fd@nixpkgs.nixlore.dev>
In-Reply-To: <91064@nixpkgs.nixlore.dev>
References: <91064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91064/commits/c7143a5226fd1336a2a89bff086e8dc5c5efc554
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../LindeBuzoGrayStippling/default.nix        | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/tools/graphics/LindeBuzoGrayStippling/default.nix

diff --git a/pkgs/tools/graphics/LindeBuzoGrayStippling/default.nix b/pkgs/tools/graphics/LindeBuzoGrayStippling/default.nix
new file mode 100644
index 000000000000..f3d19819170b
--- /dev/null
+++ b/pkgs/tools/graphics/LindeBuzoGrayStippling/default.nix
@@ -0,0 +1,45 @@
+{ stdenv, fetchFromGitHub, cmake, qtbase, wrapQtAppsHook }:
+
+stdenv.mkDerivation rec {
+  pname = "LindeBuzoGrayStippling";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "MarcSpicker";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256:1k5izyrw560pyk64v63vjq4vj5n2hp1nxfb6f24h6cjn7ilh21c7";
+  };
+
+  buildInputs = [ qtbase ];
+  nativeBuildInputs = [ cmake wrapQtAppsHook ];
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp LBGStippling $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "http://graphics.uni-konstanz.de/publikationen/Deussen2017LindeBuzoGray/index.html";
+    description = "Interactive Stippling tool to create stippled version of images";
+    longDescription = ''
+      Stippling is the creation of a pattern simulating varying
+      degrees of solidity or shading by using small dots of various
+      sizes. The technique can be used both for artistic purposes, but
+      also to avoid the use of photographs for websites and print.
+      This tool by Marc Spicker from the department of Visual
+      Computing from the University of Konstanz was created to support
+      a paper for the ACM Transactions on Graphics called "Weighted
+      Linde-Buzo-Gray Stippling". Best results are achieved by using
+      graphics with high contrast; especially with portraits this
+      means you should preprocess with a photo editor. The tool
+      on an adaptive version of Lloyd's optimization method that
+      distributes points based on Voronoi diagrams.
+    '';
+    maintainers = with maintainers; [ leenaars ];
+    platforms = platforms.all;
+    license = licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8465c5060030..e3360f89279b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20699,6 +20699,8 @@ in
     portaudio = portaudio2014;
   };
 
+  LindeBuzoGrayStippling = libsForQt5.callPackage ../tools/graphics/LindeBuzoGrayStippling { };
+
   lingot = callPackage ../applications/audio/lingot { };
 
   linuxband = callPackage ../applications/audio/linuxband { };
