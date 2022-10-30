From: "tshaynik" <tshaynik@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verovio: init at 4.2.0
Date: Sun, 30 Oct 2022 08:02:06 +0000
Message-ID: <198613.patch.fba0d7a64ff6@nixpkgs.nixlore.dev>
In-Reply-To: <198613@nixpkgs.nixlore.dev>
References: <198613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198613/commits/fba0d7a64ff68a6eff64e17d65f4dd0588c912ea
X-GitHub-Login: tshaynik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add verovio tool for engraving MEI music notation as SVG
---
 pkgs/by-name/ve/verovio/package.nix | 67 +++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ve/verovio/package.nix

diff --git a/pkgs/by-name/ve/verovio/package.nix b/pkgs/by-name/ve/verovio/package.nix
new file mode 100644
index 000000000000..eed70fd263f6
--- /dev/null
+++ b/pkgs/by-name/ve/verovio/package.nix
@@ -0,0 +1,67 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  git,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "verovio";
+  version = "4.2.0";
+
+  src = fetchFromGitHub {
+    owner = "rism-digital";
+    repo = "verovio";
+    rev = "version-${finalAttrs.version}";
+    hash = "sha256-PjBtnt46pHV3rDlwltVxfUMlgNoZGnI9CfnFtk2/j3s=";
+    leaveDotGit = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    git
+    makeWrapper
+  ];
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    cd tools
+    patchShebangs .
+    cmake ../cmake
+    make -j 8
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mkdir -p $out/share/
+
+    mv verovio $out/bin
+    cp -R $src/data $out/share/verovio
+
+    wrapProgram $out/bin/verovio \
+      --add-flags "-r $out/share/verovio"
+
+    runHook postInstall
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = ''
+      A fast, portable and lightweight library for engraving Music Encoding Initiative (MEI) digital scores into SVG images.
+    '';
+    homepage = "https://www.verovio.org/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ tshaynik ];
+    platforms = platforms.all;
+  };
+})
