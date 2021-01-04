From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/34] lomiri.click: init at unstable 2020-05-17
Date: Mon, 04 Jan 2021 02:49:34 +0000
Message-ID: <108366.patch.c67333494625@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/c673334946255b257076d86e6075a199db532206
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binaries broken, but libs required for another derivation
---
 pkgs/desktops/lomiri/click/default.nix | 75 ++++++++++++++++++++++++++
 pkgs/desktops/lomiri/default.nix       |  1 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/click/default.nix

diff --git a/pkgs/desktops/lomiri/click/default.nix b/pkgs/desktops/lomiri/click/default.nix
new file mode 100644
index 000000000000..473d8c7dabac
--- /dev/null
+++ b/pkgs/desktops/lomiri/click/default.nix
@@ -0,0 +1,75 @@
+# broken binary but libraries & pkg-config needed for system-settings
+# pkg-config files have pre-expanded paths
+# this whole thing is one huge mess, desperately need
+{ stdenv, fetchFromGitHub
+, autoconf, automake, libtool, perl, intltool, vala, pkg-config, getopt, python3, wrapGAppsHook
+, glib, json-glib, libgee, gobject-introspection, systemd
+}:
+
+let
+  version = "2020-05-17";
+  src = fetchFromGitHub {
+    owner = "ubports";
+    repo = "click";
+    rev = "06912463aa63b407fcaf895bce6c9cd537bf6914";
+    sha256 = "0kgrskami9rjk0qkrnzm3kd209nxzf5hmw3cdqkhp5rfd548csry";
+  };
+  click-c = stdenv.mkDerivation {
+    pname = "click-c-unstable";
+    inherit version src;
+
+    outputs = [ "out" "click_package" ];
+
+    postPatch = ''
+      substituteInPlace click_package/tests/Makefile.am \
+        --replace "PKG_CONFIG_PATH=" 'PKG_CONFIG_PATH=$(PKG_CONFIG_PATH):'
+      substituteInPlace Makefile.am \
+        --replace "debhelper" ""
+      sed -i -e '1!d' Makefile.am
+    '';
+
+    nativeBuildInputs = [
+      autoconf automake libtool perl intltool vala pkg-config getopt
+    ];
+
+    buildInputs = [ glib json-glib libgee gobject-introspection systemd ];
+
+    propagatedBuildInputs = [ json-glib libgee gobject-introspection ];
+
+    configureFlags = [
+      "--disable-packagekit"
+      "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
+      "--with-systemduserunitdir=${placeholder "out"}/lib/systemd/user"
+    ];
+
+    preConfigure = ''
+      ./autogen.sh
+    '';
+
+    postInstall = ''
+      mkdir $click_package
+      cp -a setup.py click_package/ $click_package
+    '';
+  };
+in
+  python3.pkgs.buildPythonApplication {
+    pname = "click-unstable";
+    inherit version src;
+
+    nativeBuildInputs = [ perl wrapGAppsHook ];
+
+    propagatedBuildInputs = [ click-c ] ++ (with python3.pkgs; [ chardet pygobject3 ]);
+
+    configurePhase = ''
+      cp -r ${click-c.click_package}/* ./
+    '';
+
+    doCheck = false; # requires dpkg
+    dontWrapGApps = true;
+
+    preFixup = ''
+      makeWrapperArgs+=(
+        "''${gappsWrapperArgs[@]}"
+      )
+    '';
+  }
diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index 8edc825a00e4..ac72d088b73e 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -12,6 +12,7 @@ let
     ubuntu-app-launch = callPackage ./ubuntu-app-launch { };
     ubuntu-ui-toolkit = callPackage ./ubuntu-ui-toolkit { };
     libqtdbusmock = callPackage ./libqtdbusmock { };
+    click = callPackage ./click { };
     dbus-cpp = callPackage ./dbus-cpp { };
     trust-store = callPackage ./trust-store{ };
   };
