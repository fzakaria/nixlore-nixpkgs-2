From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] monado: init at 0.4.1
Date: Wed, 16 Dec 2020 05:33:56 +0000
Message-ID: <107001.patch.5e55caf29ee5@nixpkgs.nixlore.dev>
In-Reply-To: <107001@nixpkgs.nixlore.dev>
References: <107001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107001/commits/5e55caf29ee594620a91774698c26b61168fcffa
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/monado/default.nix | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 ++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/libraries/monado/default.nix

diff --git a/pkgs/development/libraries/monado/default.nix b/pkgs/development/libraries/monado/default.nix
new file mode 100644
index 000000000000..4faf16969567
--- /dev/null
+++ b/pkgs/development/libraries/monado/default.nix
@@ -0,0 +1,55 @@
+{ stdenv, fetchFromGitLab, writeText, cmake, doxygen, glslang, pkgconfig
+, python3, SDL2, dbus, eigen, gst-plugins-base, gstreamer, hidapi, libXrandr
+, libav, libjpeg, libsurvive, libusb1, libuv, opencv, openhmd, vulkan-headers
+, vulkan-loader, wayland, wayland-protocols }:
+
+stdenv.mkDerivation rec {
+  pname = "monado";
+  version = "0.4.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "monado";
+    repo = "monado";
+    rev = "v${version}";
+    sha256 = "114aif79dqyn2qg07mkv6lzmqn15k6fdcii818rdf5g4bp7zzzgm";
+  };
+
+  nativeBuildInputs = [ cmake doxygen glslang pkgconfig python3 ];
+
+  cmakeFlags = [ "-DXRT_BUILD_DRIVER_SURVIVE=On" ];
+
+  buildInputs = [
+    SDL2
+    dbus
+    eigen
+    gst-plugins-base
+    gstreamer
+    hidapi
+    libav
+    libjpeg
+    libsurvive
+    libusb1
+    libuv
+    opencv
+    openhmd
+    vulkan-headers
+    vulkan-loader
+    wayland
+    wayland-protocols
+    libXrandr
+  ];
+
+  # Help openxr-loader find this runtime
+  setupHook = writeText "setup-hook" ''
+    export XDG_CONFIG_DIRS=@out@/etc/xdg''${XDG_CONFIG_DIRS:+:''${XDG_CONFIG_DIRS}}
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://gitlab.freedesktop.org/monado/monado";
+    description = "An open source OpenXR runtime";
+    platforms = platforms.linux;
+    license = licenses.mit;
+    maintainers = with maintainers; [ expipiplus1 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89f4582c1e99..d09f2fb5ab37 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25666,6 +25666,11 @@ in
 
   lnd = callPackage ../applications/blockchains/lnd.nix { };
 
+  monado = callPackage ../development/libraries/monado {
+    inherit (gst_all_1) gstreamer gst-plugins-base;
+    inherit (xorg) libXrandr;
+  };
+
   monero = callPackage ../applications/blockchains/monero {
     inherit (darwin.apple_sdk.frameworks) CoreData IOKit PCSC;
     boost = boost17x;
