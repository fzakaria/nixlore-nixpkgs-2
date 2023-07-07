From: "Sam Bossley" <bossley.samuel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wlay: init at ed31606
Date: Fri, 07 Jul 2023 23:17:40 +0000
Message-ID: <242151.patch.90f428885156@nixpkgs.nixlore.dev>
In-Reply-To: <242151@nixpkgs.nixlore.dev>
References: <242151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242151/commits/90f42888515650653896a6e1478dc6d0ad75de6f
X-GitHub-Login: bossley9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/wlay/default.nix | 52 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/tools/wayland/wlay/default.nix

diff --git a/pkgs/tools/wayland/wlay/default.nix b/pkgs/tools/wayland/wlay/default.nix
new file mode 100644
index 000000000000..50237d6dc3d0
--- /dev/null
+++ b/pkgs/tools/wayland/wlay/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, cmake
+, libepoxy
+, extra-cmake-modules
+, fetchFromGitHub
+, glfw3
+, wayland
+, xorg
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wlay";
+  version = "ed316060ac3ac122c0d3d8918293e19dfe9a6c90";
+
+  src = fetchFromGitHub {
+    owner = "atx";
+    repo = "wlay";
+    rev = version;
+    hash = "sha256-Lu+EyoDHiXK9QzD4jdwbllCOCl2aEU+uK6/KxC2AUGQ=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    libepoxy
+    extra-cmake-modules
+    glfw3
+    wayland
+    xorg.libX11
+  ];
+
+  buildPhase = ''
+    cd $TMPDIR
+    cmake $src
+    make
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $TMPDIR/wlay $out/bin/wlay
+    chmod 555 $out/bin/wlay
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/atx/wlay";
+    description = "Graphical output management for Wayland";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9847af05129..829e6c9848d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4532,6 +4532,8 @@ with pkgs;
 
   wl-screenrec = callPackage ../tools/wayland/wl-screenrec { };
 
+  wlay = callPackage ../tools/wayland/wlay { };
+
   wlogout = callPackage ../tools/wayland/wlogout { };
 
   wlopm = callPackage ../tools/wayland/wlopm { };
