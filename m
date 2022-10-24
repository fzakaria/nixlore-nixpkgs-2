From: =?utf-8?q?Martin_Erts=C3=A5s?= <martiert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dspdfviewer: init at 1.15.1
Date: Mon, 24 Oct 2022 05:51:20 +0000
Message-ID: <197489.patch.7cc962a03759@nixpkgs.nixlore.dev>
In-Reply-To: <197489@nixpkgs.nixlore.dev>
References: <197489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197489/commits/7cc962a03759c9c32cb12607c1fec90331f595bc
X-GitHub-Login: martiert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/dspdfviewer/default.nix            | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/applications/office/dspdfviewer/default.nix

diff --git a/pkgs/applications/office/dspdfviewer/default.nix b/pkgs/applications/office/dspdfviewer/default.nix
new file mode 100644
index 000000000000..ecee68e164d0
--- /dev/null
+++ b/pkgs/applications/office/dspdfviewer/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, boost
+, qtbase
+, qttools
+, libsForQt512
+, wrapQtAppsHook}:
+
+stdenv.mkDerivation rec {
+  pname = "dspdfviewer";
+  version = "1.15.1";
+
+  src = fetchFromGitHub {
+    owner = "dannyedel";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0n1biiyi77inkyfmzfvl84jp69hqlnsphbr9j97gsh0np6pxnf1l";
+  };
+
+  buildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    boost
+    qtbase
+    qttools
+    libsForQt512.poppler
+    wrapQtAppsHook
+  ];
+
+  cmakeFlags = [
+    "-DBuildTests=Off"
+  ];
+
+  meta = with lib; {
+    description = "Multi screen pdf presentation viewer designed for latex-beamer";
+    homepage = "https://dspdfviewer.danny-edel.de";
+    license = with licenses; [ gpl2Plus ];
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ martiert ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 29973ea019f5..81bf9ea02d0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6357,6 +6357,8 @@ with pkgs;
 
   dsp = callPackage ../tools/audio/dsp { };
 
+  dspdfviewer = qt512.callPackage ../applications/office/dspdfviewer {};
+
   dirdiff = callPackage ../tools/text/dirdiff {
     tcl = tcl-8_5;
     tk = tk-8_5;
