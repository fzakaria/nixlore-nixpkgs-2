From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/22] vtk-m: init at 1.7.1
Date: Sat, 07 May 2022 09:39:04 +0000
Message-ID: <171934.patch.a99a04bd1161@nixpkgs.nixlore.dev>
In-Reply-To: <171934@nixpkgs.nixlore.dev>
References: <171934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171934/commits/a99a04bd1161c0f2665861b58439017516d71a0e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vtk-m/default.nix | 40 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/libraries/vtk-m/default.nix

diff --git a/pkgs/development/libraries/vtk-m/default.nix b/pkgs/development/libraries/vtk-m/default.nix
new file mode 100644
index 000000000000..4e66ab3d1a9a
--- /dev/null
+++ b/pkgs/development/libraries/vtk-m/default.nix
@@ -0,0 +1,40 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, cmake
+# , diy
+}:
+
+stdenv.mkDerivation rec {
+  pname = "VTK-m";
+  version = "1.7.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.kitware.com";
+    owner = "vtk";
+    repo = "vtk-m";
+    rev = "v${version}";
+    sha256 = "kkHc2ny+KjzgfaehoulaUfetx5y/dezyHd93mULElxs=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    # diy
+  ];
+
+  cmakeFlags = [
+    # Currently not supported:
+    # "-DVTKM_USE_EXTERNAL_DIY:BOOL=ON"
+  ];
+
+  meta = with lib; {
+    description = "A toolkit of scientific visualization algorithms for emerging processor architectures";
+    homepage = "https://m.vtk.org/";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e1f28c3695f8..3e407bfb807a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21048,6 +21048,8 @@ with pkgs;
   vtk = vtk_8;
   vtkWithQt5 = vtk_8_withQt5;
 
+  vtk-m = callPackage ../development/libraries/vtk-m { };
+
   vulkan-extension-layer = callPackage ../tools/graphics/vulkan-extension-layer { };
   vulkan-headers = callPackage ../development/libraries/vulkan-headers { };
   vulkan-loader = callPackage ../development/libraries/vulkan-loader { inherit (darwin) moltenvk; };
