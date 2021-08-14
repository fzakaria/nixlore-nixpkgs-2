From: "Tobias Fischbach" <tobias@Tobiass-Air.fritz.box>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] Grace is a WYSIWYG 2D plotting tool for the X Window System and M*tif. - maintainer-list.nix: add netforceexplorer (me) - all-packages.nix: add grace - default.nix: build instructions for grace
Date: Sat, 14 Aug 2021 19:06:24 +0000
Message-ID: <134067.patch.c402ebd86a2b@nixpkgs.nixlore.dev>
In-Reply-To: <134067@nixpkgs.nixlore.dev>
References: <134067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134067/commits/c402ebd86a2b99dcfb4cd9f678e8807d66b916f1
X-GitHub-Login: NetForceExplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  7 +++
 pkgs/tools/graphics/grace/default.nix | 74 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 +
 3 files changed, 83 insertions(+)
 create mode 100644 pkgs/tools/graphics/grace/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2e1efa65be99..fdb1025bfe5e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7616,6 +7616,13 @@
     githubId = 34162313;
     name = "Jason Wing";
   };
+  netforceexplorer = {
+    email = "netforce-explorer-dev@outlook.com";
+    github = "netforceexplorer";
+    githubId = 20754345;
+    name = "Tobias Fischbach";
+
+  };
   netixx = {
     email = "dev.espinetfrancois@gmail.com";
     github = "netixx";
diff --git a/pkgs/tools/graphics/grace/default.nix b/pkgs/tools/graphics/grace/default.nix
new file mode 100644
index 000000000000..f959fb651fad
--- /dev/null
+++ b/pkgs/tools/graphics/grace/default.nix
@@ -0,0 +1,74 @@
+{ lib
+, gccStdenv
+, fetchurl
+, coreutils
+, motif
+, fftw
+, netcdf
+, libpng
+, libjpeg_original
+, libX11
+, libSM
+, libXext
+, libXmu
+, libXp
+, libXpm
+, libXt
+}:
+
+gccStdenv.mkDerivation rec {
+    pname = "grace";
+    version = "5.1.25";
+    src = fetchurl {
+        url = "ftp://ftp.fu-berlin.de/unix/graphics/grace/src/grace5/grace-5.1.25.tar.gz";
+        sha256 = "751ab9917ed0f6232073c193aba74046037e185d73b77bab0f5af3e3ff1da2ac";
+    };
+
+    buildInputs = [
+      coreutils
+      motif
+      fftw
+      netcdf
+      libpng
+      libjpeg_original
+      libX11
+      libSM
+      libXext
+      libXmu
+      libXp
+      libXpm
+      libXt
+    ];
+
+    configurePhase = ''
+        ./configure --enable-grace-home=$out \
+                    --prefix=$out \
+                    --disable-debug \
+                    --with-bundled-t1lib=yes
+    '';
+
+    buildPhase = ''
+        NIX_CFLAGS_COMPILE="-Wno-implicit-function-declaration -Wno-format-security $NIX_CFLAGS_COMPILE"
+
+        make -j $(nproc)
+        make install
+    '';
+
+    meta = with lib; {
+      homepage = "https://plasma-gate.weizmann.ac.il/Grace/";
+      description = "Grace is a WYSIWYG 2D plotting tool for the X Window System and M*tif. Grace is a descendant of ACE/gr, also known as Xmgr, and runs on practically any version of Unix-like OS.";
+    platforms = platforms.linux ++ platforms.darwin;
+    license = {
+      # GNU GENERAL PUBLIC LICENSE
+
+      # Version 2, June 1991
+
+      # Copyright (C) 1989, 1991 Free Software Foundation, Inc.
+      # 59 Temple Place - Suite 330, Boston, MA  02111-1307, USA
+
+      # Everyone is permitted to copy and distribute verbatim copies
+      # of this license document, but changing it is not allowed.
+    };
+    maintainers = with maintainers; [ netforceexplorer ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dbfbd62173cc..89f2e83901e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19793,6 +19793,8 @@ with pkgs;
 
   graph-cli = callPackage ../tools/graphics/graph-cli { };
 
+  grace = callPackage ../tools/graphics/grace { };
+
   h2o = callPackage ../servers/http/h2o { };
 
   haka = callPackage ../tools/security/haka { };
