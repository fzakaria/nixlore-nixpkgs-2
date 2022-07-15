From: "Yuriy Taraday" <yorik.sar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] efifs: init at 1.9
Date: Fri, 15 Jul 2022 13:37:52 +0000
Message-ID: <181598.patch.a9be51701221@nixpkgs.nixlore.dev>
In-Reply-To: <181598@nixpkgs.nixlore.dev>
References: <181598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181598/commits/a9be51701221b5a6fc6e19605842209034090dcf
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EfiFs is a collection of EFI drivers for different filesystems extracted
from GRUB source code.
---
 pkgs/tools/misc/efifs/default.nix | 66 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/tools/misc/efifs/default.nix

diff --git a/pkgs/tools/misc/efifs/default.nix b/pkgs/tools/misc/efifs/default.nix
new file mode 100644
index 000000000000..549dc045c196
--- /dev/null
+++ b/pkgs/tools/misc/efifs/default.nix
@@ -0,0 +1,66 @@
+{ stdenv
+, lib
+, edk2
+, fetchFromGitHub
+, python3
+, nasm
+}:
+let
+  version = "1.9";
+
+  targetArch =
+    if stdenv.isi686 then
+      "IA32"
+    else if stdenv.isx86_64 then
+      "X64"
+    else if stdenv.isAarch64 then
+      "AARCH64"
+    else
+      throw "Unsupported architecture";
+
+  efifsSrc = fetchFromGitHub {
+    owner = "pbatard";
+    repo = "efifs";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    sha256 = "sha256-p+o020w4lREOAYnUkhVKfjeKxS73YCCd9Jnue0IFSRY=";
+  };
+in
+edk2.mkDerivation "EfiFsPkg/EfiFsPkg.dsc" {
+  pname = "efifs";
+  inherit version;
+
+  postUnpack = ''
+    echo "unpacking ${efifsSrc} to ${edk2.src.name}/EfiFsPkg"
+    cp -r ${efifsSrc} ${edk2.src.name}/EfiFsPkg
+  '';
+
+  preConfigure = ''
+    (chmod -R u+w EfiFsPkg; cd EfiFsPkg/grub; patch -p1 < ../0001-GRUB-fixes.patch)
+  '';
+
+  PYTHON_COMMAND = "${python3}/bin/python";
+
+  nativeBuildInputs = [ nasm ];
+
+  preBuild = ''
+    patchShebangs --build ./EfiFsPkg/set_grub_cpu.sh
+    ./EfiFsPkg/set_grub_cpu.sh ${targetArch}
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    install -D Build/EfiFs/*/${targetArch}/*.efi $out
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "EfiFs - EFI File System Drivers";
+    homepage = "https://efi.akeo.ie";
+    # EfiFs license, though edk2 is bsd2
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ YorikSar ];
+    platforms = edk2.meta.platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2a73b261309..e0f771de7eab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6084,6 +6084,8 @@ with pkgs;
 
   elasticsearch-curator = callPackage ../tools/admin/elasticsearch-curator { };
 
+  efifs = callPackage ../tools/misc/efifs {};
+
   embree = callPackage ../development/libraries/embree { };
   embree2 = callPackage ../development/libraries/embree/2.x.nix { };
 
