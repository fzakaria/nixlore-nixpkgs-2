From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guestfs-tools: init at 1.48.2
Date: Fri, 07 Oct 2022 23:28:13 +0000
Message-ID: <195002.patch.b63f48310fc5@nixpkgs.nixlore.dev>
In-Reply-To: <195002@nixpkgs.nixlore.dev>
References: <195002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195002/commits/b63f48310fc53763473de94843a70484f74856bd
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/guestfs-tools/default.nix           | 76 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/tools/guestfs-tools/default.nix

diff --git a/pkgs/development/tools/guestfs-tools/default.nix b/pkgs/development/tools/guestfs-tools/default.nix
new file mode 100644
index 000000000000..aa4488c67c94
--- /dev/null
+++ b/pkgs/development/tools/guestfs-tools/default.nix
@@ -0,0 +1,76 @@
+{ lib
+, stdenv
+, fetchurl
+, pkg-config
+, libguestfs-with-appliance
+, ncurses
+, cpio
+, cdrkit
+, flex
+, bison
+, qemu
+, hivex
+, bash-completion
+, pcre2
+, libxml2
+, libvirt
+, jansson
+, getopt
+, perlPackages
+, ocamlPackages
+, xz
+, openssl
+}:
+
+stdenv.mkDerivation rec {
+  pname = "guestfs-tools";
+  version = "1.48.2";
+
+  src = fetchurl {
+    url = "https://download.libguestfs.org/guestfs-tools/${lib.versions.majorMinor version}-stable/${pname}-${version}.tar.gz";
+    sha256 = "sha256-G9l5sG5g5kMlSXzg0GX8+Et7M9/k2dRLMBgsMI4MaxA=";
+  };
+
+  nativeBuildInputs = [
+    bison
+    cdrkit
+    cpio
+    flex
+    getopt
+    pkg-config
+    qemu
+  ] ++ (with perlPackages; [ perl libintl-perl GetoptLong ModuleBuild ])
+    ++ (with ocamlPackages; [ ocaml findlib ]);
+  buildInputs = [
+    libguestfs-with-appliance
+    ncurses
+    jansson
+    pcre2
+    hivex
+    libxml2
+    libvirt
+    bash-completion
+    xz
+    openssl
+  ] ++ (with ocamlPackages; [ ocamlbuild ocaml_libvirt gettext-stub ounit2 ]);
+
+  postPatch = ''
+    patchShebangs ocaml-dep.sh.in ocaml-link.sh.in run.in
+  '';
+
+  makeFlags = [ "LIBGUESTFS_PATH=${libguestfs-with-appliance}/lib/guestfs" ];
+
+  installFlags = [
+    "BASH_COMPLETIONS_DIR=${placeholder "out"}/share/bash-completion/completions"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Tools for accessing and modifying virtual machine disk images";
+    license = with licenses; [ gpl2Plus lgpl21Plus ];
+    homepage = "https://libguestfs.org/";
+    maintainers = with maintainers; [ offline astro ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9cfdc1f70e02..34167c2f9a79 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18995,6 +18995,8 @@ with pkgs;
 
   gts = callPackage ../development/libraries/gts { };
 
+  guestfs-tools = callPackage ../development/tools/guestfs-tools { };
+
   gumbo = callPackage ../development/libraries/gumbo { };
 
   gvfs = callPackage ../development/libraries/gvfs { };
