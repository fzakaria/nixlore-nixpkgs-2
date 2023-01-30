From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/61] kenlm: init at unstable-2022-07-03
Date: Mon, 30 Jan 2023 10:02:20 +0000
Message-ID: <213532.patch.1664fb8a4d7b@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/1664fb8a4d7bbbcb5a4dda65ce2a699fbf609b74
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/kenlm/default.nix  | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/libraries/science/math/kenlm/default.nix

diff --git a/pkgs/development/libraries/science/math/kenlm/default.nix b/pkgs/development/libraries/science/math/kenlm/default.nix
new file mode 100644
index 000000000000..dfded641dc0f
--- /dev/null
+++ b/pkgs/development/libraries/science/math/kenlm/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, boost
+, zlib
+, bzip2
+, lzma
+, eigen
+}:
+
+stdenv.mkDerivation rec {
+  pname = "kenlm";
+  version = "unstable-2022-07-03";
+
+  src = fetchFromGitHub {
+    owner = "kpu";
+    repo = "kenlm";
+    # repo has no tags. use latest commit
+    rev = "bcd4af619a2fa45f5876d8855f7876cc09f663af";
+    sha256 = "sha256-ZQbtexUtB/5N/Rpvw8yc80TRde7eqlsoh2aN9LtL0K8=";
+  };
+
+  # fix: Could NOT find Eigen3 (missing: Eigen3_DIR)
+  # FindEigen3.cmake cannot find eigen
+  postPatch = ''
+    rm -v cmake/modules/FindEigen3.cmake
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    boost
+    zlib
+    bzip2
+    lzma
+    eigen
+  ];
+
+  meta = {
+    homepage = "https://github.com/kpu/kenlm";
+    description = "Faster and Smaller Language Model Queries";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ milahu ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 188e75b56337..f4627fcc0a19 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8654,6 +8654,8 @@ with pkgs;
 
   kent = callPackage ../applications/science/biology/kent { };
 
+  kenlm = callPackage ../development/libraries/science/math/kenlm { };
+
   keybase = callPackage ../tools/security/keybase {
     # Reasoning for the inherited apple_sdk.frameworks:
     # 1. specific compiler errors about: AVFoundation, AudioToolbox, MediaToolbox
