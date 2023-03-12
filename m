From: "novenary" <streetwalkermc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wine-nine-standalone: init at 0.9
Date: Sun, 12 Mar 2023 17:03:18 +0000
Message-ID: <220853.patch.95d7e8ce595f@nixpkgs.nixlore.dev>
In-Reply-To: <220853@nixpkgs.nixlore.dev>
References: <220853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220853/commits/95d7e8ce595faa66145f7fa0688ea8a3124a3253
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #58701
---
 .../wine-nine-standalone/default.nix          | 22 ++++++++
 .../emulators/wine-nine-standalone/nine.nix   | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ++
 3 files changed, 84 insertions(+)
 create mode 100644 pkgs/applications/emulators/wine-nine-standalone/default.nix
 create mode 100644 pkgs/applications/emulators/wine-nine-standalone/nine.nix

diff --git a/pkgs/applications/emulators/wine-nine-standalone/default.nix b/pkgs/applications/emulators/wine-nine-standalone/default.nix
new file mode 100644
index 000000000000..8ca9b0fd8c81
--- /dev/null
+++ b/pkgs/applications/emulators/wine-nine-standalone/default.nix
@@ -0,0 +1,22 @@
+{ lib, symlinkJoin, makeWrapper, bash, wine, nine32, nine64 }:
+
+symlinkJoin {
+  inherit (nine64) name pname version meta;
+
+  nativeBuildInputs = [ makeWrapper ];
+  paths = [ wine ];
+
+  postBuild = ''
+    [[ -x "$out"/bin/wine ]] && wrapProgram "$out"/bin/wine \
+      --prefix WINEDLLPATH ':' ${lib.escapeShellArg "${nine32}/lib/wine"} \
+      --prefix WINEDLLPATH ':' ${lib.escapeShellArg "${nine64}/lib/wine"}
+
+    [[ -x "$out"/bin/wine64 ]] && wrapProgram "$out"/bin/wine64 \
+      --prefix WINEDLLPATH ':' ${lib.escapeShellArg "${nine32}/lib/wine"} \
+      --prefix WINEDLLPATH ':' ${lib.escapeShellArg "${nine64}/lib/wine"}
+
+    # Convenience symlink for ninewinecfg
+    # Many wine commands like wineboot resolve to `wine $0.exe "$@"`
+    ln -s wineboot "$out"/bin/ninewinecfg
+  '';
+}
diff --git a/pkgs/applications/emulators/wine-nine-standalone/nine.nix b/pkgs/applications/emulators/wine-nine-standalone/nine.nix
new file mode 100644
index 000000000000..cee181fe6bee
--- /dev/null
+++ b/pkgs/applications/emulators/wine-nine-standalone/nine.nix
@@ -0,0 +1,56 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkg-config
+, meson
+, ninja
+, libGL
+, libdrm
+, mesa
+, xorg
+, wine
+, wine64
+}:
+
+let
+  arch = if stdenv.is32bit then "32" else "64";
+in
+stdenv.mkDerivation rec {
+  pname = "wine-nine-standalone";
+  version = "0.10-unstable";
+
+  src = fetchFromGitHub {
+    owner = "iXit";
+    repo = pname;
+    #rev = "v${version}"
+    rev = "5ba57d60a351d87d3b2ef18acd8e43a15e2ece6b";
+    hash = "sha256-3b0irtj5aDEXkpOZNJgw2Ba5RXnYA90mcmncNILIszM=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    (if stdenv.is32bit then wine else wine64)
+  ];
+  buildInputs = [ libGL libdrm mesa.driversdev xorg.libX11 ];
+
+  preConfigure = ''
+    ./bootstrap.sh --distro nixos
+  '';
+
+  mesonFlags = [
+    "--buildtype" "release"
+    "--prefix" "${placeholder "out"}"
+    "--cross-file" "tools/cross-wine${arch}"
+  ];
+
+  meta = {
+    description = "Standalone Gallium Nine library for Wine";
+    homepage = "https://github.com/iXit/wine-nine-standalone";
+    changelog = "https://github.com/iXit/wine-nine-standalone/releases";
+    maintainers = [ lib.maintainers.novenary ];
+    license = lib.licenses.lgpl21Plus;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9103cf91a26..9f8a142c6ed2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38924,6 +38924,12 @@ with pkgs;
 
   wineasio = callPackage ../applications/emulators/wineasio { };
 
+  wine-nine = callPackage ../applications/emulators/wine-nine-standalone {
+    nine32 = pkgsi686Linux.wine-nine-standalone-unwrapped;
+    nine64 = wine-nine-standalone-unwrapped;
+  };
+  wine-nine-standalone-unwrapped = callPackage ../applications/emulators/wine-nine-standalone/nine.nix { };
+
   wishbone-tool = callPackage ../development/tools/misc/wishbone-tool { };
 
   with-shell = callPackage ../applications/misc/with-shell { };
