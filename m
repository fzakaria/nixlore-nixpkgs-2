From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dduper: init at 0.04
Date: Thu, 21 Jan 2021 21:18:26 +0000
Message-ID: <110393.patch.dc74c1966659@nixpkgs.nixlore.dev>
In-Reply-To: <110393@nixpkgs.nixlore.dev>
References: <110393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110393/commits/dc74c19666597c7b2cec8835f1f51898ec5803be
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/filesystems/btrfs-progs/default.nix |  3 +
 pkgs/tools/filesystems/dduper/default.nix     | 63 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 68 insertions(+)
 create mode 100644 pkgs/tools/filesystems/dduper/default.nix

diff --git a/pkgs/tools/filesystems/btrfs-progs/default.nix b/pkgs/tools/filesystems/btrfs-progs/default.nix
index 84ceea384c3a..73db31254c35 100644
--- a/pkgs/tools/filesystems/btrfs-progs/default.nix
+++ b/pkgs/tools/filesystems/btrfs-progs/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, fetchurl, pkg-config, attr, acl, zlib, libuuid, e2fsprogs, lzo
 , asciidoc, xmlto, docbook_xml_dtd_45, docbook_xsl, libxslt, zstd, python3
+, patches ? []
 }:
 
 stdenv.mkDerivation rec {
@@ -31,6 +32,8 @@ stdenv.mkDerivation rec {
 
   configureFlags = lib.optional stdenv.hostPlatform.isMusl "--disable-backtrace";
 
+  inherit patches;
+
   meta = with lib; {
     description = "Utilities for the btrfs filesystem";
     homepage = "https://btrfs.wiki.kernel.org/";
diff --git a/pkgs/tools/filesystems/dduper/default.nix b/pkgs/tools/filesystems/dduper/default.nix
new file mode 100644
index 000000000000..c1ae56d5dfe4
--- /dev/null
+++ b/pkgs/tools/filesystems/dduper/default.nix
@@ -0,0 +1,63 @@
+{ stdenv, fetchFromGitHub, python3Packages, btrfs-progs }:
+
+let
+  our-btrfs-progs = btrfs-progs.override {
+    patches = [ patch ];
+  };
+
+  version = "0.04";
+
+  src = fetchFromGitHub {
+    owner = "Lakshmipathi";
+    repo = "dduper";
+    rev = "v${version}";
+    sha256 = "09ncdawxkffldadqhfblqlkdl05q2qmywxyg6p61fv3dr2f2v5wm";
+  };
+
+  patch = stdenv.mkDerivation {
+    name = "btrfs-csum.patch";
+
+    inherit src;
+
+    phases = [ "unpackPhase" "installPhase" ];
+
+    installPhase = ''
+      cp patch/btrfs-progs-v5.6.1/0001-Print-csum-for-a-given-file-on-stdout.patch $out
+    '';
+  };
+in
+python3Packages.buildPythonPackage rec {
+  pname = "dduper";
+
+  inherit src version;
+
+  buildInputs = [ our-btrfs-progs ];
+
+  pythonPath = [ python3Packages.python
+    python3Packages.numpy
+    python3Packages.ptable ];
+
+  prePatch = ''
+    sed -i 's,/usr/sbin/btrfs\.static,'${our-btrfs-progs}/bin/btrfs, dduper
+  '';
+
+  doCheck = false;
+  dontUseSetuptoolsBuild = true;
+  dontUsePipInstall = true;
+
+  buildPhase = ":";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp dduper $out/bin
+
+    wrapPythonPrograms
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Block-level out-of-band BTRFS dedupe tool";
+    homepage = "https://github.com/Lakshmipathi/dduper";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7d13ca561c2a..d49b678096e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2118,6 +2118,8 @@ in
 
   duperemove = callPackage ../tools/filesystems/duperemove { };
 
+  dduper = callPackage ../tools/filesystems/dduper { };
+
   dvc = callPackage ../applications/version-management/dvc { };
 
   dvc-with-remotes = callPackage ../applications/version-management/dvc {
