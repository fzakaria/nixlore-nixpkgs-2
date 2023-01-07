From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lagui: init at 5.0.0
Date: Sat, 07 Jan 2023 10:25:47 +0000
Message-ID: <209448.patch.430495ec32c5@nixpkgs.nixlore.dev>
In-Reply-To: <209448@nixpkgs.nixlore.dev>
References: <209448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209448/commits/430495ec32c5e3c540a8cd431da512f3aa6fe1c3
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lagui/package.nix | 52 +++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/la/lagui/package.nix

diff --git a/pkgs/by-name/la/lagui/package.nix b/pkgs/by-name/la/lagui/package.nix
new file mode 100644
index 000000000000..560832e66dcb
--- /dev/null
+++ b/pkgs/by-name/la/lagui/package.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, fetchzip
+, cmake
+, freetype
+, glew
+, libpng
+, libGL
+, xorg
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lagui";
+  version = "0.1";
+
+  src = fetchzip {
+    url = "https://www.wellobserve.com/Files/LaGUI/LaGUI_src_v${finalAttrs.version}_with_fonts.tar.gz";
+    hash = lib.fakeHash;
+  };
+
+  # Can't override the variable for some reason
+  postPatch = ''
+    sed -ie '/\(set\|SET\)(LAGUI_FONT_CUSTOM_PATH/d' CMakeLists.txt
+    cat CMakeLists.txt
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  propagatedBuildInputs = [
+    freetype
+    glew
+    libGL
+    libpng
+    xorg.libX11
+    xorg.libXcursor
+    xorg.libXi
+  ];
+
+  cmakeFlags = [ "-DLAGUI_FONT_CUSTOM_PATH=${placeholder "out"}/share/fonts/lagui" ];
+
+  meta = with lib; {
+    homepage = "https://www.wellobserve.com/?post=20221022165137";
+    description = "An OpenGL based data driven graphical application framework";
+    # OFL is for noto font. TODO patch in our own noto fonts and use src without fonts
+    license = [ licenses.gpl3Plus licenses.ofl ];
+    # https://github.com/NixOS/nixpkgs/pull/209448#issuecomment-1374716174
+    platforms = intersectLists (intersectLists platforms.littleEndian platforms."64bit") platforms.linux;
+    maintainers = with maintainers; [ fgaz ];
+  };
+})
