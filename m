From: "hnrch-br" <henriquefurlandelgado@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] odin4: init at 7.3.1
Date: Fri, 27 Nov 2026 01:38:31 +0000
Message-ID: <593936.patch.13a0fceda8f8@nixpkgs.nixlore.dev>
In-Reply-To: <593936@nixpkgs.nixlore.dev>
References: <593936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593936/commits/13a0fceda8f805ab0170a12a8d74d220937a3236
X-GitHub-Login: hnrch-br
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127013831.7mRZBzztSPBaUIxwJ3deOH1eNFjZAwacAVj4PGV2Dpg@z>

---
 pkgs/by-name/od/odin4/package.nix | 81 +++++++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/od/odin4/package.nix

diff --git a/pkgs/by-name/od/odin4/package.nix b/pkgs/by-name/od/odin4/package.nix
new file mode 100644
index 000000000000..d15bec4195e9
--- /dev/null
+++ b/pkgs/by-name/od/odin4/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  cryptopp,
+  libusb1,
+  qt6,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "odin4";
+  version = "7.3.1";
+
+  src = fetchFromGitHub {
+    owner = "Llucs";
+    repo = "odin4";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HJeZbGxnbVL7Mxq72ejABBMbJsCA78HM1RcSWcqlfIA=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "pkg_check_modules(CRYPTOPP REQUIRED libcrypto++)" "pkg_check_modules(CRYPTOPP REQUIRED libcryptopp)"
+  '';
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  doCheck = true;
+
+  dontWrapQtApps = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    cryptopp
+    libusb1
+    qt6.qtbase
+    qt6.qtwayland
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "ODIN4_BUILD_GUI" true)
+    (lib.cmakeBool "ODIN4_BUILD_TESTS" finalAttrs.doCheck)
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin/ $out/lib/udev/rules.d
+    cp -v ${finalAttrs.pname} $out/bin
+    cp -v ${finalAttrs.pname}-gui $out/bin
+    cp -v ${finalAttrs.src}/udev/60-${finalAttrs.pname}.rules $out/lib/udev/rules.d
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapQtApp $out/bin/odin4-gui
+  '';
+
+  meta = {
+    description = "odin4 is a flash tool for Samsung devices";
+    homepage = "https://github.com/Llucs/odin4";
+    license = lib.licenses.asl20;
+    mainProgram = "odin4";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      hnrch-br
+    ];
+  };
+})
