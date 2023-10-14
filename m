From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/32] pypatchmatch
Date: Sat, 14 Oct 2023 00:13:42 +0000
Message-ID: <260968.patch.0ad68344670c@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/0ad68344670c6b9099136ede3da84297c0e7f6bf
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypatchmatch/default.nix   | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/pypatchmatch/default.nix

diff --git a/pkgs/development/python-modules/pypatchmatch/default.nix b/pkgs/development/python-modules/pypatchmatch/default.nix
new file mode 100644
index 000000000000..ea7a93c6fb67
--- /dev/null
+++ b/pkgs/development/python-modules/pypatchmatch/default.nix
@@ -0,0 +1,67 @@
+{ buildPythonPackage
+, pkg-config
+, stdenv
+, fetchzip
+, setuptools
+, isPy27
+, numpy
+, opencv4
+, pillow
+, symlinkJoin
+}:
+
+let
+  # https://github.com/invoke-ai/InvokeAI/blob/34f8117241dc961e78929bda30ce3b4f19e707cf/docs/installation/060_INSTALL_PATCHMATCH.md
+  opencv4Fixed = symlinkJoin {
+    name = "opencv4Fixed";
+    paths = [ opencv4 ];
+    postBuild = ''
+      cp -r $out/lib/pkgconfig/opencv4.pc $out/lib/pkgconfig/opencv.pc
+    '';
+  };
+  libpatchmatch = stdenv.mkDerivation {
+    name = "libpatchmatch";
+    sourceRoot = [ "source/patchmatch" ];
+    nativeBuildInputs = [
+      pkg-config
+      opencv4Fixed
+    ];
+    src = fetchzip {
+      url = "https://github.com/invoke-ai/PyPatchMatch/archive/129863937a8ab37f6bbcec327c994c0f932abdbc.zip";
+      sha256 = "sha256-kHYih9fjhtYfyNYzW4kwzm62N+GaOQQOOlSkO4PH3lw=";
+    };
+
+    installPhase = ''
+      mkdir -p $out/lib
+      cp libpatchmatch.so $out/lib/
+    '';
+  };
+in
+buildPythonPackage {
+  pname = "pypatchmatch";
+  version = "129863937a8ab37f6bbcec327c994c0f932abdbc";
+
+  disabled = isPy27;
+
+  src = fetchzip {
+    url = "https://github.com/invoke-ai/PyPatchMatch/archive/129863937a8ab37f6bbcec327c994c0f932abdbc.zip";
+    sha256 = "sha256-kHYih9fjhtYfyNYzW4kwzm62N+GaOQQOOlSkO4PH3lw=";
+  };
+
+  propagatedBuildInputs = [
+    setuptools
+    numpy
+    pillow
+  ];
+
+  doCheck = false;
+
+  postInstall = ''
+    cp ${libpatchmatch}/lib/libpatchmatch.so $out/lib/*/site-packages/patchmatch/
+  '';
+
+  meta = {
+    description = "This library implements the PatchMatch based inpainting algorithm.";
+    homepage = "https://github.com/invoke-ai/PyPatchMatch";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 38f5eddd307b..36114942370e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10689,6 +10689,8 @@ self: super: with self; {
 
   pypass = callPackage ../development/python-modules/pypass { };
 
+  pypatchmatch = callPackage ../development/python-modules/pypatchmatch { };
+
   pypblib = callPackage ../development/python-modules/pypblib { };
 
   pypca = callPackage ../development/python-modules/pypca { };
