From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/61] flashlight: init at 0.4.0 DRAFT
Date: Mon, 30 Jan 2023 10:01:48 +0000
Message-ID: <213532.patch.1fe9708120f1@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/1fe9708120f1e41431069db36536c2686530a70b
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/flashlight/default.nix       | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/libraries/science/math/flashlight/default.nix

diff --git a/pkgs/development/libraries/science/math/flashlight/default.nix b/pkgs/development/libraries/science/math/flashlight/default.nix
new file mode 100644
index 000000000000..e4bffcb2a6eb
--- /dev/null
+++ b/pkgs/development/libraries/science/math/flashlight/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, googletest
+, cereal
+, arrayfire
+, oneDNN
+, mkl
+, mpi
+}:
+
+stdenv.mkDerivation rec {
+  pname = "flashlight";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "flashlight";
+    repo = "flashlight";
+    rev = "v${version}";
+    sha256 = "sha256-1RgEBA59SydmwSoNlkaO5lwAwcHlgzI4viSkji8I1U8=";
+  };
+
+  postPatch = ''
+    cp ${./flashlight_fl_tensor_backend_jit_CMakeLists.txt} flashlight/fl/tensor/backend/jit/CMakeLists.txt
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    googletest
+    cereal
+    arrayfire
+    oneDNN
+    mkl
+    mpi
+  ];
+
+  # workaround for https://github.com/NixOS/nixpkgs/issues/213585
+  # cmake would replace "/opt" with "/var/empty" in
+  # https://github.com/flashlight/flashlight/blob/a97cf69db1a2d8a10b61dbf7f900ed3804525e77/flashlight/fl/tensor/backend/jit/CMakeLists.txt#L7
+  preConfigure = ''
+    fixCmakeFiles() { return; }
+  '';
+
+  meta = {
+    homepage = "https://github.com/flashlight/wav2letter";
+    description = "A C++ standalone library for machine learning";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ milahu ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 37d92f8cff59..936bc648e9ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7140,6 +7140,8 @@ with pkgs;
 
   flashbench = callPackage ../os-specific/linux/flashbench { };
 
+  flashlight = callPackage ../development/libraries/science/math/flashlight { };
+
   flatpak = callPackage ../development/libraries/flatpak { };
 
   flatpak-builder = callPackage ../development/tools/flatpak-builder {
