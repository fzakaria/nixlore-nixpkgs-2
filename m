From: "Evan Richter" <evanjrichter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] oneVPL: init at 2023.3.1
Date: Sat, 08 Jul 2023 22:52:41 +0000
Message-ID: <242359.patch.869d7955da33@nixpkgs.nixlore.dev>
In-Reply-To: <242359@nixpkgs.nixlore.dev>
References: <242359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242359/commits/869d7955da33db9315208a5a7b5b6a5a79ac22fe
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/oneVPL/default.nix | 64 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/libraries/oneVPL/default.nix

diff --git a/pkgs/development/libraries/oneVPL/default.nix b/pkgs/development/libraries/oneVPL/default.nix
new file mode 100644
index 000000000000..5208dcf9ad27
--- /dev/null
+++ b/pkgs/development/libraries/oneVPL/default.nix
@@ -0,0 +1,64 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, libdrm
+, libffi
+, libpciaccess
+, libva
+, libX11
+, libXau
+, libXdmcp
+, wayland
+, wayland-protocols
+}:
+
+stdenv.mkDerivation rec {
+  pname = "onevpl";
+  version = "2023.3.1";
+
+  outputs = [ "out" "bin" "dev" ];
+
+  src = fetchFromGitHub {
+    owner = "oneapi-src";
+    repo = "oneVPL";
+    rev = "v${version}";
+    sha256 = "sha256-kFW5n3uGTS+7ATKAuVff5fK3LwEKdCQVgGElgypmrG4=";
+  };
+
+  cmakeFlags = [
+    "-DVPL_INSTALL_PKGCONFIGDIR=${placeholder "dev"}"
+    "-DVPL_INSTALL_ENVDIR=${placeholder "dev"}"
+    "-DBUILD_TESTS=OFF"
+    "-DENABLE_DRI3=ON"
+    "-DENABLE_DRM=ON"
+    "-DENABLE_VA=ON"
+    "-DENABLE_WAYLAND=ON"
+    "-DENABLE_X11=ON"
+    "-DINSTALL_EXAMPLE_CODE=OFF"
+  ];
+
+  nativeBuildInputs = [ cmake pkg-config ];
+
+  buildInputs = [
+    libdrm
+    libffi
+    libpciaccess
+    libva
+    libX11
+    libXau
+    libXdmcp
+    wayland
+    wayland-protocols
+  ];
+
+  meta = {
+    description = "oneAPI Video Processing Library, dispatcher, tools, and examples";
+    homepage = "https://github.com/oneapi-src/oneVPL";
+    changelog = "https://github.com/oneapi-src/oneVPL/releases/tag/v${version}";
+    license = [ lib.licenses.mit ];
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.evanrichter ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70f40239351a..d66e3a71f99c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24300,6 +24300,8 @@ with pkgs;
 
   oneko = callPackage ../applications/misc/oneko { };
 
+  oneVPL = callPackage ../development/libraries/oneVPL { };
+
   oniguruma = callPackage ../development/libraries/oniguruma { };
 
   oobicpl = callPackage ../development/libraries/science/biology/oobicpl { };
