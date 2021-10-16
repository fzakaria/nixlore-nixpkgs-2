From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] openvg.shivavg: init 0.2.1-e0da003 [TODO remove]
Date: Sat, 16 Oct 2021 14:44:48 +0000
Message-ID: <141883.patch.c146686b2001@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/c146686b200161bc0a56a64ceb34ec8c7eafb36b
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openvg/default.nix | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/development/libraries/openvg/default.nix

diff --git a/pkgs/development/libraries/openvg/default.nix b/pkgs/development/libraries/openvg/default.nix
new file mode 100644
index 000000000000..b624c69e3a5b
--- /dev/null
+++ b/pkgs/development/libraries/openvg/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, libGLU
+, freeglut
+, libglvnd
+, glew
+, xlibs
+, libjpeg
+, mmv # mcp
+}:
+
+rec {
+  shivavg = stdenv.mkDerivation rec {
+    pname = "shivavg";
+    version = "0.2.1-e0da003";
+
+    nativeBuildInputs = [ cmake ];
+
+    buildInputs = [
+      #libGL # -> libglvnd
+      libGLU
+      freeglut
+      libglvnd # GL/glx.h
+      glew
+      libjpeg
+      xlibs.libX11 # X11/Xlib.h for GL/glx.h
+    ];
+
+    src = fetchFromGitHub {
+      owner = "vpxyz";
+      repo = "ShivaVG";
+      rev = "e0da00336ae731ad76d93312a8542a079a39cd9d";
+      sha256 = "IrzIMggjwoEppJ0pL+vrPbRpo3anvxt/784AZYD5eXo=";
+    };
+
+    cmakeFlags = [ "-DBUILD_ALL_EXAMPLES=no" ]; # 20 seconds vs 320 seconds
+
+    meta = with lib; {
+      description = "OpenVG implementation, based on OpenGL";
+      homepage    = "https://github.com/vpxyz/ShivaVG";
+      platforms   = platforms.linux;
+      license     = licenses.lgpl2Only;
+      #maintainers = [ maintainers.TODO ];
+    };
+  };
+
+  shivavg-examples = shivavg.overrideAttrs (shivavg: {
+    # TODO link to shivavg/lib/libOpenVG.so
+    nativeBuildInputs = shivavg.nativeBuildInputs ++ [ mmv ];
+    pname = "shivavg-examples";
+    cmakeFlags = [];
+    postInstall = ''
+      mkdir $out/bin
+      mcp "examples/test_*" "$out/bin/shivavg-example-#1"
+    '';
+  });
+}
