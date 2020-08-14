From: "Louis Tim Larsen" <louis@louis.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appmenu-gtk3-module: init at 7.6
Date: Fri, 14 Aug 2020 10:40:30 +0000
Message-ID: <95412.patch.ae3bad3972a6@nixpkgs.nixlore.dev>
In-Reply-To: <95412@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412/commits/ae3bad3972a6efb7ce6a0b96c1c554fb47e98c6c
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/appmenu-gtk3-module/default.nix | 69 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/libraries/appmenu-gtk3-module/default.nix

diff --git a/pkgs/development/libraries/appmenu-gtk3-module/default.nix b/pkgs/development/libraries/appmenu-gtk3-module/default.nix
new file mode 100644
index 000000000000..4a70d77af32d
--- /dev/null
+++ b/pkgs/development/libraries/appmenu-gtk3-module/default.nix
@@ -0,0 +1,69 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, fetchpatch
+, meson
+, cmake
+, pkg-config
+, systemd
+, gtk-doc
+, docbook-xsl-nons
+, ninja
+, glib
+, gtk3
+, wrapGAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "appmenu-gtk3-module";
+  version = "0.7.6";
+
+  outputs = [ "out" "devdoc" ];
+
+  src = fetchFromGitLab {
+    owner = "vala-panel-project";
+    repo = "vala-panel-appmenu";
+    rev = version;
+    sha256 = "sha256:1ywpygjwlbli65203ja2f8wwxh5gbavnfwcxwg25v061pcljaqmm";
+  };
+
+  sourceRoot = "source/subprojects/appmenu-gtk-module";
+
+  nativeBuildInputs = [
+    meson
+    cmake
+    pkg-config
+    systemd
+    gtk-doc
+    docbook-xsl-nons
+    ninja
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+  ];
+
+  preConfigure = ''
+    substituteInPlace meson_options.txt --replace "value: ['2','3']" "value: ['3']"
+  '';
+
+  mesonFlags = [
+    "-Dgtk_doc=true"
+    "--prefix=${placeholder "out"}"
+  ];
+
+  PKG_CONFIG_GTK__3_0_LIBDIR = "${placeholder "out"}/lib";
+  PKG_CONFIG_SYSTEMD_SYSTEMDUSERUNITDIR = "${placeholder "out"}/lib/systemd/user";
+
+  postInstall = ''
+    glib-compile-schemas "$out/share/glib-2.0/schemas"
+  '';
+
+  meta = with lib; {
+    description = "Port of the Unity GTK 3 Module";
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ louisdk1 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4c0d5a0bb52..95d5f26d1c8a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -153,6 +153,8 @@ with pkgs;
 
   ### BUILD SUPPORT
 
+  appmenu-gtk3-module = callPackage ../development/libraries/appmenu-gtk3-module {};
+
   auditBlasHook = makeSetupHook
     { name = "auto-blas-hook"; deps = [ blas lapack ]; }
     ../build-support/setup-hooks/audit-blas.sh;
