From: "Maxim Schuwalow" <maxim.schuwalow@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus-engines.rime: init at 1.4.0
Date: Mon, 30 Nov 2020 12:59:28 +0000
Message-ID: <105449.patch.1b94c6d0acd4@nixpkgs.nixlore.dev>
In-Reply-To: <105449@nixpkgs.nixlore.dev>
References: <105449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105449/commits/1b94c6d0acd4aaf0ce1c348b769911ddc4f6ec55
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ibus-engines/ibus-rime/default.nix        | 51 +++++++++++++++++++
 .../ibus-engines/ibus-rime/fix-paths.patch    | 24 +++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 77 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
 create mode 100644 pkgs/tools/inputmethods/ibus-engines/ibus-rime/fix-paths.patch

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
new file mode 100644
index 000000000000..a85871626a38
--- /dev/null
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
@@ -0,0 +1,51 @@
+{ stdenv, fetchFromGitHub, pkg-config, ibus, cmake, libnotify, librime, brise }:
+
+let rime-data = "${brise}/share/rime-data";
+in stdenv.mkDerivation rec {
+  pname = "ibus-rime";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "rime";
+    repo = "ibus-rime";
+    rev = version;
+    sha256 = "0zbajz7i18vrqwdyclzywvsjg6qzaih64jhi3pkxp7mbw8jc5vhy";
+  };
+
+  patches = [ ./fix-paths.patch ];
+
+  nativeBuildInputs = [ pkg-config cmake ];
+
+  buildInputs = [ ibus libnotify librime ];
+
+  postPatch = ''
+    # set compiled-in DATA_DIR so resources can be found
+    substituteInPlace rime_config.h \
+      --replace '#define IBUS_RIME_SHARED_DATA_DIR IBUS_RIME_INSTALL_PREFIX "/share/rime-data"' \
+                '#define IBUS_RIME_SHARED_DATA_DIR "${rime-data}"' \
+      --replace '#define IBUS_RIME_ICONS_DIR IBUS_RIME_INSTALL_PREFIX "/share/ibus-rime/icons"' \
+                '#define IBUS_RIME_ICONS_DIR "${placeholder "out"}/share/ibus-rime/icons"'
+  '';
+
+  cmakeFlags = [ "-DRIME_DATA_DIR=${rime-data}" ];
+
+  installPhase = ''
+    runHook preInstall
+    make --directory .. install PREFIX=$out builddir=$PWD
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    substituteInPlace $out/share/ibus/component/rime.xml \
+      --replace '/usr/lib/ibus-rime' "$out/libexec" \
+      --replace '/usr/share' "$out/share"
+  '';
+
+  meta = with stdenv.lib; {
+    isIbusEngine = true;
+    description = "Rime Input Method Engine for Linux/IBus";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ mschuwalow ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-rime/fix-paths.patch b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/fix-paths.patch
new file mode 100644
index 000000000000..b5522e344e4f
--- /dev/null
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/fix-paths.patch
@@ -0,0 +1,24 @@
+diff --git a/Makefile b/Makefile
+index 1fd0c25..0859399 100644
+--- a/Makefile
++++ b/Makefile
+@@ -2,7 +2,7 @@ ifeq (${PREFIX},)
+ 	PREFIX=/usr
+ endif
+ sharedir = $(DESTDIR)$(PREFIX)/share
+-libexecdir = $(DESTDIR)$(PREFIX)/lib
++libexecdir = $(DESTDIR)$(PREFIX)/libexec
+
+ ifeq (${builddir},)
+ 	builddir=build
+@@ -23,8 +23,8 @@ ibus-engine-rime-static:
+ install:
+ 	install -m 755 -d $(sharedir)/ibus/component
+ 	install -m 644 -t $(sharedir)/ibus/component/ rime.xml
+-	install -m 755 -d $(libexecdir)/ibus-rime
+-	install -m 755 -t $(libexecdir)/ibus-rime/ $(builddir)/ibus-engine-rime
++	install -m 755 -d $(libexecdir)
++	install -m 755 -t $(libexecdir) $(builddir)/ibus-engine-rime
+ 	install -m 755 -d $(sharedir)/ibus-rime
+ 	install -m 755 -d $(sharedir)/ibus-rime/icons
+ 	install -m 644 -t $(sharedir)/ibus-rime/icons/ icons/*.png
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a0af82b8b145..1f200358d97c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3033,6 +3033,8 @@ in
       protobuf = pkgs.protobuf3_8.overrideDerivation (oldAttrs: { stdenv = clangStdenv; });
     };
 
+    rime = callPackage ../tools/inputmethods/ibus-engines/ibus-rime { };
+
     table = callPackage ../tools/inputmethods/ibus-engines/ibus-table { };
 
     table-chinese = callPackage ../tools/inputmethods/ibus-engines/ibus-table-chinese {
