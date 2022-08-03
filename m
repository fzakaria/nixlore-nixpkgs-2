From: "Tom Wieczorek" <tom@bibbu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] guestfs-tools: init at 1.48.2
Date: Wed, 03 Aug 2022 15:47:17 +0000
Message-ID: <185029.patch.4a086f2e10c2@nixpkgs.nixlore.dev>
In-Reply-To: <185029@nixpkgs.nixlore.dev>
References: <185029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185029/commits/4a086f2e10c2e9add994ff7237f5f9f496c23206
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of libguestfs 1.46, many of the CLI tools have moved to the new
guestfs-tools project.

* https://github.com/libguestfs/libguestfs/blob/ab2d624f46b6cb69a332f513ea32a1f7c9170ca5/docs/guestfs-release-notes-1.46.pod
* https://github.com/rwmjones/guestfs-tools
---
 .../tools/guestfs-tools/default.nix           | 116 ++++++++++++++++++
 .../development/tools/guestfs-tools/tests.nix |  35 ++++++
 pkgs/top-level/all-packages.nix               |   8 ++
 3 files changed, 159 insertions(+)
 create mode 100644 pkgs/development/tools/guestfs-tools/default.nix
 create mode 100644 pkgs/development/tools/guestfs-tools/tests.nix

diff --git a/pkgs/development/tools/guestfs-tools/default.nix b/pkgs/development/tools/guestfs-tools/default.nix
new file mode 100644
index 000000000000..9a5f723398b8
--- /dev/null
+++ b/pkgs/development/tools/guestfs-tools/default.nix
@@ -0,0 +1,116 @@
+{ lib
+, stdenv
+, fetchurl
+, autoreconfHook
+, bison
+, cdrkit
+, cpio
+, flex
+, getopt
+, makeWrapper
+, pkg-config
+, qemu
+, ocamlPackages
+, perlPackages
+, bash-completion
+, jansson
+, libvirt
+, libxcrypt
+, libxml2
+, ncurses
+, pcre2
+, xz
+, hivex
+, libguestfs
+, guestfs-tools
+, callPackage
+, appliance ? null
+}:
+
+assert appliance == null || lib.isDerivation appliance;
+
+stdenv.mkDerivation rec {
+  pname = "guestfs-tools";
+  version = "1.48.2";
+
+  src = fetchurl {
+    url = "https://download.libguestfs.org/${pname}/${lib.versions.majorMinor version}-stable/${pname}-${version}.tar.gz";
+    sha256 = "sha256-G9l5sG5g5kMlSXzg0GX8+Et7M9/k2dRLMBgsMI4MaxA=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    autoreconfHook
+    bison
+    cdrkit
+    cpio
+    flex
+    getopt
+    hivex
+    makeWrapper
+    pkg-config
+    qemu
+    perlPackages.perl
+  ] ++ (with ocamlPackages; [
+    ocaml
+    ocamlbuild
+    findlib
+    gettext-stub
+  ]);
+
+  buildInputs = [
+    bash-completion
+    hivex
+    jansson
+    libvirt
+    libxcrypt
+    libxml2
+    ncurses
+    pcre2
+    xz
+    perlPackages.perl
+  ] ++ (with ocamlPackages; [
+    gettext-stub
+    ounit2
+  ]);
+
+  propagatedBuildInputs = [
+    hivex
+    (libguestfs.override { inherit appliance; })
+  ] ++ (with perlPackages; [
+    libintl-perl
+    ModuleBuild
+  ]);
+
+  postPatch = ''
+    for file in {*.sh.in,run.in}; do
+      substituteInPlace "$file" --replace '#!/bin/bash' '#!${stdenv.shell}'
+    done
+
+    patchShebangs .
+  '';
+
+  makeFlags = [
+    "BASH_COMPLETIONS_DIR=${placeholder "out"}/share/bash-completion/completions"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/virt-win-reg \
+      --prefix PERL5LIB : "$PERL5LIB"
+  '';
+
+  passthru.tests = callPackage ./tests.nix {
+    libguestfs = libguestfs.override { inherit appliance; };
+    guestfs-tools = guestfs-tools.override { inherit appliance; };
+  };
+
+  meta = with lib; {
+    description = "Tools for accessing and modifying guest disk images.";
+    license = with licenses; [ gpl2Plus lgpl21Plus ];
+    homepage = "https://libguestfs.org/";
+    maintainers = with maintainers; [ twz123 ];
+    platforms = platforms.linux;
+    # this is to avoid "output size exceeded"
+    hydraPlatforms = if appliance != null then appliance.meta.hydraPlatforms else platforms.linux;
+  };
+}
diff --git a/pkgs/development/tools/guestfs-tools/tests.nix b/pkgs/development/tools/guestfs-tools/tests.nix
new file mode 100644
index 000000000000..76746500e4f9
--- /dev/null
+++ b/pkgs/development/tools/guestfs-tools/tests.nix
@@ -0,0 +1,35 @@
+{ guestfs-tools
+, libguestfs
+, runCommand
+}:
+
+let
+  inherit (guestfs-tools) pname version;
+in
+{
+  version-tests = runCommand "${pname}-version-tests"
+    {
+      VERSION = version;
+      GUESTFS_TOOLS = "${guestfs-tools}";
+      LIBGUESTFS_PNAME = libguestfs.pname;
+      LIBGUESTFS_VERSION = libguestfs.version;
+
+      meta.timeout = 60;
+    } ''
+    for bin in "$GUESTFS_TOOLS"/bin/*; do
+      expected="''${bin##*/} $VERSION"
+      case "''${bin##*/}" in
+      virt-win-reg) expected="$(printf '%s\n%s %s' "$expected" "$LIBGUESTFS_PNAME" "$LIBGUESTFS_VERSION")" ;;
+      esac
+      actual="$("$bin" --version)"
+      if [ "$actual" != "$expected" ]; then
+        echo Error: program version does not match package version >&2
+        echo Expected: "$expected" >&2
+        echo Actual: "$actual" >&2
+        exit 1
+      fi
+    done
+
+    touch -- "$out"
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb4f26a9956c..5f087d9dca43 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34929,6 +34929,14 @@ with pkgs;
     buildGoModule = buildGo117Module;
   };
 
+  guestfs-tools = callPackage ../development/tools/guestfs-tools {
+    autoreconfHook = buildPackages.autoreconfHook264;
+  };
+  guestfs-tools-with-appliance = guestfs-tools.override {
+    appliance = libguestfs-appliance;
+    autoreconfHook = buildPackages.autoreconfHook264;
+  };
+
   guetzli = callPackage ../applications/graphics/guetzli { };
 
   gummi = callPackage ../applications/misc/gummi { };
