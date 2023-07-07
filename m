From: "Sam Bossley" <bossley.samuel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wlay: init at ed31606
Date: Fri, 07 Jul 2023 01:35:14 +0000
Message-ID: <241995.patch.ff55cfa2f60e@nixpkgs.nixlore.dev>
In-Reply-To: <241995@nixpkgs.nixlore.dev>
References: <241995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241995/commits/ff55cfa2f60e23c1b0032647ad3225d9a419208a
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
index a875af27b7d6..179b291198e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4532,6 +4532,8 @@ with pkgs;
 
   wl-screenrec = callPackage ../tools/wayland/wl-screenrec { };
 
+  wlay = callPackage ../tools/wayland/wlay { };
+
   wlogout = callPackage ../tools/wayland/wlogout { };
 
   wlopm = callPackage ../tools/wayland/wlopm { };
