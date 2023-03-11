From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] servo: init at unstable-2023-03-11
Date: Sat, 11 Mar 2023 11:28:58 +0000
Message-ID: <220648.patch.d59b0e8a1beb@nixpkgs.nixlore.dev>
In-Reply-To: <220648@nixpkgs.nixlore.dev>
References: <220648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220648/commits/d59b0e8a1bebae298b309d21972b7ce72ff87ccb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/servo/package.nix | 93 +++++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/se/servo/package.nix

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
new file mode 100644
index 000000000000..3db59bf106f4
--- /dev/null
+++ b/pkgs/by-name/se/servo/package.nix
@@ -0,0 +1,93 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fontconfig
+, freetype
+, openssl
+, libunwind
+, xorg
+, gst_all_1
+, rustup
+, cmake
+, dbus
+, gcc
+, git
+, pkg-config
+, which
+, llvm
+, autoconf213
+, perl
+, yasm
+, m4
+, python3
+, darwin
+}:
+
+stdenv.mkDerivation {
+  pname = "servo";
+  version = "0-unstable-2024-05-22";
+
+  src = fetchFromGitHub {
+    owner = "servo";
+    repo = "servo";
+    rev = "9f32809671c8c8e79d59c95194dcc466452299fc";
+    hash = "";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [
+    # Native dependencies
+    fontconfig
+    freetype
+    openssl
+    libunwind
+    xorg.libxcb
+
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-bad
+
+    rustup
+
+    # Build utilities
+    cmake dbus gcc git pkg-config which llvm autoconf213 perl yasm m4
+    (python3.withPackages (ps: with ps; [virtualenv pip dbus]))
+
+  ] ++ (lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.AppKit
+  ]);
+
+  enableParallelBuilding = true;
+
+  configurePhase = ''
+    runHook preConfigure
+
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    ./mach build --release
+
+    runHook postBuild
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+
+    ./mach run --release tests/html/about-mozilla.html
+
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    homepage = "https://servo.org";
+    description = "Servo is a prototype web browser engine written in the Rust language.";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ GaetanLepage ];
+    platforms = platforms.unix;
+  };
+}
