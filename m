From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plymouth: unstable-2021-10-18 -> unstable-2023-02-22
Date: Wed, 22 Feb 2023 18:49:03 +0000
Message-ID: <217728.patch.a2b024e49dec@nixpkgs.nixlore.dev>
In-Reply-To: <217728@nixpkgs.nixlore.dev>
References: <217728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217728/commits/a2b024e49deca597ba9c6fc2f7a1f40d305337cb
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/plymouth.nix        |  28 +---
 ...d-option-for-installation-sysconfdir.patch |  37 ++++++
 pkgs/os-specific/linux/plymouth/default.nix   | 120 +++++++++---------
 .../plymouth/dont-create-broken-symlink.patch |  13 ++
 4 files changed, 113 insertions(+), 85 deletions(-)
 create mode 100644 pkgs/os-specific/linux/plymouth/add-option-for-installation-sysconfdir.patch
 create mode 100644 pkgs/os-specific/linux/plymouth/dont-create-broken-symlink.patch

diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
index a1ab70938575..e0138a07dc8b 100644
--- a/nixos/modules/system/boot/plymouth.nix
+++ b/nixos/modules/system/boot/plymouth.nix
@@ -19,30 +19,10 @@ let
     osVersion = config.system.nixos.release;
   };
 
-  plymouthLogos = pkgs.runCommand "plymouth-logos" { inherit (cfg) logo; } ''
-    mkdir -p $out
-
-    # For themes that are compiled with PLYMOUTH_LOGO_FILE
-    mkdir -p $out/etc/plymouth
-    ln -s $logo $out/etc/plymouth/logo.png
-
-    # Logo for bgrt theme
-    # Note this is technically an abuse of watermark for the bgrt theme
-    # See: https://gitlab.freedesktop.org/plymouth/plymouth/-/issues/95#note_813768
-    mkdir -p $out/share/plymouth/themes/spinner
-    ln -s $logo $out/share/plymouth/themes/spinner/watermark.png
-
-    # Logo for spinfinity theme
-    # See: https://gitlab.freedesktop.org/plymouth/plymouth/-/issues/106
-    mkdir -p $out/share/plymouth/themes/spinfinity
-    ln -s $logo $out/share/plymouth/themes/spinfinity/header-image.png
-  '';
-
   themesEnv = pkgs.buildEnv {
     name = "plymouth-themes";
     paths = [
       plymouth
-      plymouthLogos
     ] ++ cfg.themePackages;
   };
 
@@ -174,8 +154,8 @@ in
 
           mkdir -p $out/renderers
           # module might come from a theme
-          cp ${themesEnv}/lib/plymouth/{text,details,label,$moduleName}.so $out
-          cp ${plymouth}/lib/plymouth/renderers/{drm,frame-buffer}.so $out/renderers
+          cp ${themesEnv}/lib/plymouth/*.so $out
+          cp ${plymouth}/lib/plymouth/renderers/*.so $out/renderers
         '';
         "/etc/plymouth/themes".source = pkgs.runCommand "plymouth-initrd-themes" {} ''
           # Check if the actual requested theme is here
@@ -249,8 +229,8 @@ in
 
       mkdir -p $out/lib/plymouth/renderers
       # module might come from a theme
-      cp ${themesEnv}/lib/plymouth/{text,details,label,$moduleName}.so $out/lib/plymouth
-      cp ${plymouth}/lib/plymouth/renderers/{drm,frame-buffer}.so $out/lib/plymouth/renderers
+      cp ${themesEnv}/lib/plymouth/*.so $out/lib/plymouth
+      cp ${plymouth}/lib/plymouth/renderers/*.so $out/lib/plymouth/renderers
 
       mkdir -p $out/share/plymouth/themes
       cp ${plymouth}/share/plymouth/plymouthd.defaults $out/share/plymouth
diff --git a/pkgs/os-specific/linux/plymouth/add-option-for-installation-sysconfdir.patch b/pkgs/os-specific/linux/plymouth/add-option-for-installation-sysconfdir.patch
new file mode 100644
index 000000000000..a93a20cfefa2
--- /dev/null
+++ b/pkgs/os-specific/linux/plymouth/add-option-for-installation-sysconfdir.patch
@@ -0,0 +1,37 @@
+diff --git a/meson.build b/meson.build
+index 650ad189..f2b982a2 100644
+--- a/meson.build
++++ b/meson.build
+@@ -10,6 +10,8 @@ pkgconfig = import('pkgconfig')
+ # General variables
+ plymouth_soversion = '5.0.0'
+ 
++sysconfdir_install = get_option('prefix') / 'etc'
++
+ plymouth_theme_path = get_option('prefix') / get_option('datadir') / 'plymouth' / 'themes/'
+ plymouth_plugin_path = get_option('prefix') / get_option('libdir') / 'plymouth/'
+ plymouth_policy_dir = get_option('prefix') / get_option('datadir') / 'plymouth/'
+diff --git a/scripts/meson.build b/scripts/meson.build
+index 0fd635b3..395bcab2 100644
+--- a/scripts/meson.build
++++ b/scripts/meson.build
+@@ -49,5 +49,5 @@ configure_file(
+ 
+ install_data(
+   'bootlog',
+-  install_dir: get_option('sysconfdir') / 'logrotate.d',
++  install_dir: sysconfdir_install / 'logrotate.d',
+ )
+diff --git a/src/meson.build b/src/meson.build
+index 13ea0d98..b3649c7f 100644
+--- a/src/meson.build
++++ b/src/meson.build
+@@ -49,7 +49,7 @@ install_data('plymouthd.defaults',
+ )
+ 
+ install_data('plymouthd.conf',
+-  install_dir: plymouth_conf_dir,
++  install_dir: sysconfdir_install / 'plymouth/',
+ )
+ 
+ install_emptydir(plymouthd_run_dir)
diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
index 4e755a28db8b..f2abfa68682a 100644
--- a/pkgs/os-specific/linux/plymouth/default.nix
+++ b/pkgs/os-specific/linux/plymouth/default.nix
@@ -1,95 +1,93 @@
 { lib
 , stdenv
-, fetchpatch
 , fetchFromGitLab
+, meson
 , pkg-config
-, autoreconfHook
+, libpng
+, udev
+, pango
+, gtk3
+, libdrm
+, libevdev
+, libxkbcommon
+, xorg
 , libxslt
+, ninja
 , docbook-xsl-nons
-, gettext
-, gtk3
 , systemd
-, pango
-, cairo
-, libdrm
 }:
 
 stdenv.mkDerivation rec {
   pname = "plymouth";
-  version = "unstable-2021-10-18";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
+  version = "unstable-2023-02-22";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
-    owner = "plymouth";
-    repo = "plymouth";
-    rev = "18363cd887dbfe7e82a2f4cc1a49ef9513919142";
-    sha256 = "sha256-+AP4ALOFdYFt/8MDXjMaHptkogCwK1iXKuza1zfMaws=";
+    owner = pname;
+    repo = pname;
+    rev = "7302b49da8b98d01ab82d23e5be74146065cffd8";
+    hash = "sha256-PgVJezSUd/E3o1YigVto5KmQlflONrmKspOmAHSc5p4=";
   };
 
+  patches = [
+    ./add-option-for-installation-sysconfdir.patch
+    ./dont-create-broken-symlink.patch
+  ];
+
   nativeBuildInputs = [
-    autoreconfHook
-    docbook-xsl-nons
-    gettext
-    libxslt
+    meson
     pkg-config
+    ninja
+    docbook-xsl-nons
   ];
 
   buildInputs = [
-    cairo
+    libpng
+    udev
+    pango
     gtk3
     libdrm
-    pango
+    libevdev
+    libxkbcommon
+    xorg.xkeyboardconfig
+    libxslt
     systemd
   ];
 
-  postPatch = ''
-    sed -i \
-      -e "s#plymouthplugindir=.*#plymouthplugindir=/etc/plymouth/plugins/#" \
-      -e "s#plymouththemedir=.*#plymouththemedir=/etc/plymouth/themes#" \
-      -e "s#plymouthpolicydir=.*#plymouthpolicydir=/etc/plymouth/#" \
-      -e "s#plymouthconfdir=.*#plymouthconfdir=/etc/plymouth/#" \
-      configure.ac
-  '';
-
-  configurePlatforms = [ "host" ];
-
-  configureFlags = [
-    "--enable-documentation"
-    "--enable-drm"
-    "--enable-gtk"
-    "--enable-pango"
-    "--enable-systemd-integration"
-    "--enable-tracing"
-    "--localstatedir=/var"
+  mesonFlags = [
     "--sysconfdir=/etc"
-    "--with-background-color=0x000000"
-    "--with-background-end-color-stop=0x000000"
-    "--with-background-start-color-stop=0x000000"
-    "--with-logo=/etc/plymouth/logo.png"
-    "--with-release-file=/etc/os-release"
-    "--with-runtimedir=/run"
-    "--with-systemdunitdir=${placeholder "out"}/etc/systemd/system"
-    "--without-rhgb-compat-link"
-    "--without-system-root-install"
-    "ac_cv_path_SYSTEMD_ASK_PASSWORD_AGENT=${lib.getBin systemd}/bin/systemd-tty-ask-password-agent"
+    "-Dlogo=/etc/plymouth/logo.png"
+    "-Dbackground-color=0x000000"
+    "-Dbackground-start-color-stop=0x000000"
+    "-Dbackground-end-color-stop=0x000000"
+    "-Drelease-file=/etc/os-release"
+    "-Dtracing=true"
+    "-Dsystemd-integration=true"
+    "-Dudev=enabled"
+    "-Dpango=enabled"
+    "-Dfreetype=enabled"
+    "-Dgtk=enabled"
+    "-Ddrm=true"
+    "-Ddocs=true"
+    "-Drunstatedir=/run"
   ];
 
-  installFlags = [
-    "localstatedir=\${TMPDIR}"
-    "plymouthd_confdir=${placeholder "out"}/etc/plymouth"
-    "plymouthd_defaultsdir=${placeholder "out"}/share/plymouth"
-    "sysconfdir=${placeholder "out"}/etc"
-  ];
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace "run_command(['scripts/generate-version.sh'], check: true).stdout().strip()" "'${version}'"
+
+    sed -i '/^install_emptydir/d' src/meson.build
+  '';
 
   postInstall = ''
-    # Makes a symlink to /usr/share/pixmaps/system-logo-white.png
-    # We'll handle it in the nixos module.
-    rm $out/share/plymouth/themes/spinfinity/header-image.png
+    ln -s "/etc/plymouth/logo.png" "$out/etc/plymouth/logo.png"
+    # Logo for spinfinity theme
+    # See: https://gitlab.freedesktop.org/plymouth/plymouth/-/issues/106
+    ln -s "/etc/plymouth/logo.png" "$out/share/plymouth/themes/spinfinity/header-image.png"
+    # Logo for bgrt theme
+    # Note this is technically an abuse of watermark for the bgrt theme
+    # See: https://gitlab.freedesktop.org/plymouth/plymouth/-/issues/95#note_813768
+    ln -s "/etc/plymouth/logo.png" "$out/share/plymouth/themes/spinner/watermark.png"
   '';
 
   meta = with lib; {
diff --git a/pkgs/os-specific/linux/plymouth/dont-create-broken-symlink.patch b/pkgs/os-specific/linux/plymouth/dont-create-broken-symlink.patch
new file mode 100644
index 000000000000..7accb7c9efcb
--- /dev/null
+++ b/pkgs/os-specific/linux/plymouth/dont-create-broken-symlink.patch
@@ -0,0 +1,13 @@
+diff --git a/themes/spinfinity/meson.build b/themes/spinfinity/meson.build
+index f48e8e55..5a2050c8 100644
+--- a/themes/spinfinity/meson.build
++++ b/themes/spinfinity/meson.build
+@@ -53,8 +53,3 @@ install_data(
+   'throbber-33.png',
+   install_dir: plymouth_theme_path / 'spinfinity',
+ )
+-
+-install_symlink('header-image.png',
+-  install_dir: plymouth_theme_path / 'spinfinity',
+-  pointing_to: plymouth_logo_file,
+-)
