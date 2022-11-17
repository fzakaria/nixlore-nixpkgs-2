From: "atha" <74566464+Pandademic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] add wlroots 0.16 - it builds!
Date: Thu, 17 Nov 2022 23:45:24 +0000
Message-ID: <201698.patch.c66fe95accd1@nixpkgs.nixlore.dev>
In-Reply-To: <201698@nixpkgs.nixlore.dev>
References: <201698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201698/commits/c66fe95accd1942d16ad505db32a2b97c7d64934
X-GitHub-Login: Pandademic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wlroots/0.16.nix | 75 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  3 +-
 2 files changed, 77 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/wlroots/0.16.nix

diff --git a/pkgs/development/libraries/wlroots/0.16.nix b/pkgs/development/libraries/wlroots/0.16.nix
new file mode 100644
index 000000000000..51762c019ac3
--- /dev/null
+++ b/pkgs/development/libraries/wlroots/0.16.nix
@@ -0,0 +1,75 @@
+{ lib, stdenv, fetchFromGitLab, meson, ninja, hwdata, cmake, pkg-config, wayland-scanner
+, libGL, wayland, wayland-protocols, libinput, libxkbcommon, pixman
+,libcap, mesa, xorg
+, libpng, ffmpeg_4, seatd, vulkan-loader, glslang
+, nixosTests
+
+, enableXWayland ? true, xwayland ? null
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wlroots";
+  version = "0.16.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "wlroots";
+    repo = "wlroots";
+    rev = version;
+    sha256 = "k7BFx1xvvsdCXNWX0XeZYwv8H/myk4p42i2Y6vjILqM=";
+  };
+
+  # $out for the library and $examples for the example programs (in examples):
+  outputs = [ "out" "examples" ];
+
+  strictDeps = true;
+  depsBuildBuild = [ pkg-config ];
+
+  nativeBuildInputs = [ meson ninja pkg-config wayland-scanner glslang cmake hwdata ];
+
+  buildInputs = [
+    libGL wayland wayland-protocols libinput libxkbcommon pixman
+    xorg.xcbutilwm xorg.libX11 libcap xorg.xcbutilimage xorg.xcbutilerrors mesa
+    libpng ffmpeg_4 xorg.xcbutilrenderutil seatd vulkan-loader
+  ]
+    ++ lib.optional enableXWayland xwayland
+  ;
+
+  mesonFlags =
+    lib.optional (!enableXWayland) "-Dxwayland=disabled"
+  ;
+
+  patchPhase = ''
+    a=$(ls /nix/store | grep hwdata | tail -n 1 )
+    
+    substituteInPlace backend/drm/meson.build --replace  "/usr/share/hwdata/pnp.ids" "/nix/store/$a/share/hwdata/pnp.ids"
+  '';
+
+  postFixup = ''
+    # Install ALL example programs to $examples:
+    # screencopy dmabuf-capture input-inhibitor layer-shell idle-inhibit idle
+    # screenshot output-layout multi-pointer rotation tablet touch pointer
+    # simple
+    mkdir -p $examples/bin
+    cd ./examples
+    for binary in $(find . -executable -type f -printf '%P\n' | grep -vE '\.so'); do
+      cp "$binary" "$examples/bin/wlroots-$binary"
+    done  
+  '';
+
+  # Test via TinyWL (the "minimum viable product" Wayland compositor based on wlroots):
+  passthru.tests.tinywl = nixosTests.tinywl;
+
+  meta = with lib; {
+    description = "A modular Wayland compositor library";
+    longDescription = ''
+      Pluggable, composable, unopinionated modules for building a Wayland
+      compositor; or about 50,000 lines of code you were going to write anyway.
+    '';
+    inherit (src.meta) homepage;
+    changelog = "https://gitlab.freedesktop.org/wlroots/wlroots/-/tags/${version}";
+    license     = licenses.mit;
+    platforms   = platforms.linux;
+    maintainers = with maintainers; [ primeos synthetica ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a79cfe743cda..2cfa4ead683b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29401,7 +29401,8 @@ with pkgs;
   wlroots = wlroots_0_15;
   wlroots_0_14 = callPackage ../development/libraries/wlroots/0.14.nix { };
   wlroots_0_15 = callPackage ../development/libraries/wlroots/0.15.nix { };
-
+  wlroots_0_16 = callPackage ../development/libraries/wlroots/0.16.nix { };
+    
   sway-unwrapped = callPackage ../applications/window-managers/sway { };
   sway = callPackage ../applications/window-managers/sway/wrapper.nix { };
   swaybg = callPackage ../applications/window-managers/sway/bg.nix { };
