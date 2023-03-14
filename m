From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dspdfviewer: init at 1.15.1
Date: Tue, 14 Mar 2023 10:30:31 +0000
Message-ID: <221152.patch.c3c8d99c58c2@nixpkgs.nixlore.dev>
In-Reply-To: <221152@nixpkgs.nixlore.dev>
References: <221152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221152/commits/c3c8d99c58c2fabb4f7166a31d8fa0cab75d3af5
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/dspdfviewer/default.nix            | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/applications/office/dspdfviewer/default.nix

diff --git a/pkgs/applications/office/dspdfviewer/default.nix b/pkgs/applications/office/dspdfviewer/default.nix
new file mode 100644
index 000000000000..60719d686dab
--- /dev/null
+++ b/pkgs/applications/office/dspdfviewer/default.nix
@@ -0,0 +1,51 @@
+{ stdenv
+, fetchFromGitHub
+, boost
+, libsForQt5
+, qt5
+, cmake
+, pkg-config
+, lib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dspdfviewer";
+  version = "1.15.1";
+
+  src = fetchFromGitHub {
+    owner = "dannyedel";
+    repo = "dspdfviewer";
+    rev = "v${version}";
+    hash = "sha256-NDjbr7kWQP1OkikveLWlGCZzJUF0u1+dnzaeE32MK1g=";
+  };
+
+  cmakeFlags = [
+    "-DDCMAKE_BUILD_TYPE=Release"
+    "-DUsePrerenderedPDF=ON"
+    "-DCMAKE_CXX_FLAGS_INIT=\"-Wno-error=deprecated-declarations\" "
+  ];
+  makeWrapperArgs = [
+    "\${qtWrapperArgs[@]}"
+  ];
+
+  buildInputs = [
+    boost
+    libsForQt5.poppler
+    qt5.qtbase
+    qt5.qttools
+    qt5.wrapQtAppsHook
+  ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  meta = with lib; {
+    description = " Dual-Screen PDF Viewer for latex-beamer";
+    homepage = "https://dspdfviewer.danny-edel.de/";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ e1mo ];
+    changelog = "https://github.com/dannyedel/dspdfviewer/blob/v${version}/CHANGELOG.md";
+    platforms = [ "x86_64-linux" "aarch64-linux" ]; # Offborg builds fail on aarch64-darwin, x86_64-darwin. I'm unable to test/debug this
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a0d1e76e1c35..8ecfb07bbc27 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6674,6 +6674,8 @@ with pkgs;
 
   dsp = callPackage ../tools/audio/dsp { };
 
+  dspdfviewer = callPackage ../applications/office/dspdfviewer { };
+
   dirdiff = callPackage ../tools/text/dirdiff {
     tcl = tcl-8_5;
     tk = tk-8_5;
