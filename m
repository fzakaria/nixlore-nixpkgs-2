From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] (WIP) Added pdcurses and asciiportal
Date: Fri, 30 Jul 2021 15:34:05 +0000
Message-ID: <132084.patch.fb0c6af91b5e@nixpkgs.nixlore.dev>
In-Reply-To: <132084@nixpkgs.nixlore.dev>
References: <132084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132084/commits/fb0c6af91b5eff554dfd522cdc7fc067d1bdaa4b
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/PDCurses/default.nix            | 116 ++++++++++++++++++
 pkgs/games/ASCIIpOrtal/default.nix            |  42 +++++++
 pkgs/top-level/all-packages.nix               |   4 +
 3 files changed, 162 insertions(+)
 create mode 100644 pkgs/development/libraries/PDCurses/default.nix
 create mode 100644 pkgs/games/ASCIIpOrtal/default.nix

diff --git a/pkgs/development/libraries/PDCurses/default.nix b/pkgs/development/libraries/PDCurses/default.nix
new file mode 100644
index 000000000000..a85b49ffb12c
--- /dev/null
+++ b/pkgs/development/libraries/PDCurses/default.nix
@@ -0,0 +1,116 @@
+{ lib, stdenv
+, fetchFromGitHub
+, SDL, SDL2, xorg
+, symlinkJoin
+}:
+
+let
+  base = rec {
+    version = "3.9";
+
+    src = fetchFromGitHub {
+      owner = "wmcbrine";
+      repo = "PDCurses";
+      rev = version;
+      sha256="sha256-DNxIwNK6hsiZC+bjbmdUGEOkJM3/fEOEFJYZOUh/f0w=";
+    };
+
+    meta = with lib; {
+      description = "PDCurses is an implentation of X/Open curses for multiple platforms";
+      homepage = "https://pdcurses.org";
+      license = licenses.publicDomain;
+      maintainers = with maintainers; [ hqurve ];
+    };
+
+  };
+
+  maker = name: {installPhase ? null, ...}@attrs:
+    stdenv.mkDerivation ( base
+    // {
+      name = "PDCurses-${name}";
+      sourceRoot = "source/${name}";
+    }
+    // attrs
+    // lib.attrsets.optionalAttrs (installPhase != null){
+      installPhase = ''
+        runHook preInstall
+
+        ${installPhase}
+
+        runHook postInstall
+      '';
+    });
+
+
+  platforms = {
+    x11 = let
+      packages = with xorg; [
+          libXt
+          libXt.dev
+          libXaw3d
+          libXmu
+          libXmu.dev
+          libX11
+          libXpm.out
+          libXpm.dev
+          xorgproto.out
+      ];
+      x11Includes = symlinkJoin {
+        name = "PDCurses-X11-includes";
+        paths = packages;
+      };
+    in {
+      nativeBuildInputs = packages;
+
+      postPatch = ''
+        # very bad way to get things to work
+        # needs to be redone
+        substituteInPlace configure \
+          --replace "/usr/X11/include" "${x11Includes}/include/X11" \
+          --replace "which dpkg" "echo "\
+          --replace "multiarch_libdir=" "multiarch_libdir=\"${x11Includes}/lib\" #"
+
+        substituteInPlace Makefile.in \
+          --replace '$(includedir)/xcurses' '$(includedir)'
+      '';
+
+      configureFlags = [
+        "--enable-widec"
+        "--with-xaw3d"
+        "--with-x"
+      ];
+      installFlags = [ "prefix=$(out)" ];
+
+      postInstall = ''
+        cp ../curspriv.h $out/include
+      '';
+    };
+    sdl1 = {
+      nativeBuildInputs = [ SDL ];
+      postBuild = ''
+        gcc -shared -o pdcurses.so *.o
+      '';
+      installPhase = ''
+        mkdir -p $out/include
+        cp pdcsdl.h $out/include
+
+        mkdir -p $out/lib
+        cp pdcurses.so $out/lib/libpdcurses.so
+      '';
+    };
+    sdl2 = {
+      nativeBuildInputs = [ SDL2 ];
+      postBuild = ''
+        gcc -shared -o pdcurses.so *.o
+      '';
+      installPhase = ''
+        mkdir -p $out/include
+        cp pdcsdl.h $out/include
+
+        mkdir -p $out/lib
+        cp pdcurses.so $out/lib/libpdcurses.so
+      '';
+    };
+  };
+in
+  lib.attrsets.mapAttrs maker platforms
diff --git a/pkgs/games/ASCIIpOrtal/default.nix b/pkgs/games/ASCIIpOrtal/default.nix
new file mode 100644
index 000000000000..ad44178db395
--- /dev/null
+++ b/pkgs/games/ASCIIpOrtal/default.nix
@@ -0,0 +1,42 @@
+{ lib, stdenv
+, fetchFromGitHub
+, PDCurses, SDL, SDL_mixer, libyamlcpp
+}:
+
+stdenv.mkDerivation rec {
+  name = "ASCIIpOrtal";
+  version = "1.3-beta8";
+
+  src = fetchFromGitHub {
+    owner = "cymonsgames";
+    repo = name;
+    rev = "v${version}";
+    sha256 = "sha256-OXTA9/PoCGTPKwPw0b/yGgKyid/vdpTtF2nvZlGfmFo=";
+  };
+
+  buildInputs = [ SDL_mixer libyamlcpp SDL PDCurses.sdl1 PDCurses.x11];
+
+  postPatch = ''
+    # change where to look for assets
+    substituteInPlace src/ap_filemgr.cpp \
+      --replace "/usr/share/asciiportal" "$out/share/asciiportal"
+
+    # optimization causes segmentation fault
+    substituteInPlace Makefile.common \
+      --replace "-O2" "-O0"
+
+    # change install location
+    substituteInPlace Makefile.default \
+      --replace '$(DESTDIR)/usr' '$(DESTDIR)'
+  '';
+
+  makeFlags = [ "DESTDIR=$(out)" ];
+  buildFlags = [ "linux" ];
+
+  meta = with lib; {
+    description = "It's like portal, but in ASCII. And 2D. Sweet look-through mechanic, tho";
+    homepage = "https://github.com/cymonsgames/ASCIIpOrtal";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ hqurve ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c15ef4e44140..62afb0a8e861 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -184,6 +184,8 @@ in
 
   antsimulator = callPackage ../games/antsimulator { };
 
+  ASCIIpOrtal = callPackage ../games/ASCIIpOrtal { };
+
   atuin = callPackage ../tools/misc/atuin {
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
   };
@@ -17869,6 +17871,8 @@ in
 
   pdal = callPackage ../development/libraries/pdal { } ;
 
+  PDCurses = callPackage ../development/libraries/PDCurses { };
+
   pdf2xml = callPackage ../development/libraries/pdf2xml {} ;
 
   pe-parse = callPackage ../development/libraries/pe-parse { };
