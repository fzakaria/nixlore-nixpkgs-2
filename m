From: "Lars Jellema" <lars.jellema@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filament: init at 1.15.0
Date: Wed, 08 Dec 2021 15:13:02 +0000
Message-ID: <149648.patch.913c76a61772@nixpkgs.nixlore.dev>
In-Reply-To: <149648@nixpkgs.nixlore.dev>
References: <149648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149648/commits/913c76a61772038044249e0a2fbf3702c5659a5f
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/filament/default.nix            | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/libraries/filament/default.nix

diff --git a/pkgs/development/libraries/filament/default.nix b/pkgs/development/libraries/filament/default.nix
new file mode 100644
index 000000000000..c199fcf86297
--- /dev/null
+++ b/pkgs/development/libraries/filament/default.nix
@@ -0,0 +1,53 @@
+{ clang11Stdenv, fetchFromGitHub, cmake, file, ninja, python3, lib
+, libXext, libXi, libglvnd, libxcb, libX11, libXxf86vm
+, darwin
+}:
+
+clang11Stdenv.mkDerivation rec {
+  pname = "filament";
+  version = "1.15.0";
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "filament";
+    rev = "v${version}";
+    sha256 = "1w11avrla9j1cjm58gm7hvf7xs5f40vjfhx2c251x6siq652zw3i";
+  };
+
+  cmakeFlags = lib.optionals clang11Stdenv.isLinux [
+    "-DUSE_STATIC_LIBCXX=OFF"
+  ];
+
+  preConfigure = ''
+    patchShebangs --build $(find -name '*.py' -or -name '*.sh')
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    file
+    ninja
+    python3
+  ];
+
+  buildInputs = [
+  ] ++ lib.optionals clang11Stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+    Cocoa
+    Foundation
+    ForceFeedback
+    OpenGL
+  ]) ++ lib.optionals clang11Stdenv.isLinux [
+    libX11
+    libXext
+    libXi
+    libXxf86vm
+    libglvnd
+    libxcb
+  ];
+
+  meta = with lib; {
+    homepage = "https://google.github.io/filament/";
+    description = "Filament is a real-time physically based rendering engine for Android, iOS, Windows, Linux, macOS, and WebGL2";
+    license = licenses.asl20;
+    maintainers = [ maintainers.lucus16 ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7655339b5813..92757b603611 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16215,6 +16215,8 @@ with pkgs;
   fftwFloat = fftwSinglePrec; # the configure option is just an alias
   fftwLongDouble = fftw.override { precision = "long-double"; };
 
+  filament = callPackage ../development/libraries/filament { };
+
   filter-audio = callPackage ../development/libraries/filter-audio {};
 
   filtron = callPackage ../servers/filtron {};
