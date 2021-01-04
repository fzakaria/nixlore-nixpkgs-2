From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/34] mir{,_1}: init at {2.2.0,1.8.1}
Date: Mon, 04 Jan 2021 02:49:22 +0000
Message-ID: <108366.patch.8232b29f522c@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/8232b29f522ce65368c2ce6152f4406a969e0f52
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/mir/1.x.nix |  7 +++
 .../window-managers/mir/default.nix           |  7 +++
 .../window-managers/mir/generic.nix           | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 ++
 4 files changed, 68 insertions(+)
 create mode 100644 pkgs/applications/window-managers/mir/1.x.nix
 create mode 100644 pkgs/applications/window-managers/mir/default.nix
 create mode 100644 pkgs/applications/window-managers/mir/generic.nix

diff --git a/pkgs/applications/window-managers/mir/1.x.nix b/pkgs/applications/window-managers/mir/1.x.nix
new file mode 100644
index 000000000000..d664d1e053e7
--- /dev/null
+++ b/pkgs/applications/window-managers/mir/1.x.nix
@@ -0,0 +1,7 @@
+{ callPackage
+}:
+
+callPackage ./generic.nix ({
+  version = "1.8.1";
+  sha256 = "1bcrvkbn3rsx30hn0g6adxzc5gx6vydf9m3rmwrhak3s6zg3xnhh";
+})
diff --git a/pkgs/applications/window-managers/mir/default.nix b/pkgs/applications/window-managers/mir/default.nix
new file mode 100644
index 000000000000..d142c2e48f59
--- /dev/null
+++ b/pkgs/applications/window-managers/mir/default.nix
@@ -0,0 +1,7 @@
+{ callPackage
+}:
+
+callPackage ./generic.nix ({
+  version = "2.2.0";
+  sha256 = "0n29k92c6s2q1yxzdrqbmlq67gbxxla7d6rvsx4jpyla659qwis0";
+})
diff --git a/pkgs/applications/window-managers/mir/generic.nix b/pkgs/applications/window-managers/mir/generic.nix
new file mode 100644
index 000000000000..962bf647f0b6
--- /dev/null
+++ b/pkgs/applications/window-managers/mir/generic.nix
@@ -0,0 +1,51 @@
+{ stdenv, fetchFromGitHub
+, cmake, pkg-config
+, wayland, boost, egl-wayland, wlcs, libglvnd, glm, protobuf, capnproto, glog, lttng-ust, udev, glib, libxcb, libX11, libXau, libXcursor, libXdmcp, libXrender, libdrm, mesa, epoxy, nettle, libxkbcommon, libinput, libxmlxx, libuuid, freetype, libyamlcpp, python3, libevdev, umockdev, gtest, libsystemtap
+
+, version
+, sha256
+}:
+
+let
+  # TODO tested at build time, figure out what for?
+  # share has unwrapped python scripts for Mir debugging
+  py = python3.withPackages (ps: with ps; [ pillow ]);
+in
+stdenv.mkDerivation rec {
+  pname = "mir";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "MirServer";
+    repo = "mir";
+    rev = "v${version}";
+    inherit sha256;
+  };
+
+  postPatch = ''
+    for cmakeFile in src{,/platforms}/CMakeLists.txt; do
+      substituteInPlace $cmakeFile \
+        --replace '$''\{CMAKE_INSTALL_PREFIX}/$''\{CMAKE_INSTALL_LIBDIR}' '$''\{CMAKE_INSTALL_FULL_LIBDIR}'
+    done
+  '';
+
+  nativeBuildInputs = [ cmake pkg-config ];
+
+  buildInputs = [ wayland boost egl-wayland wlcs libglvnd glm protobuf capnproto glog lttng-ust udev glib libxcb libX11 libXau libXcursor libXdmcp libXrender libdrm mesa epoxy nettle libxkbcommon libinput libxmlxx libuuid freetype libyamlcpp py libevdev umockdev gtest libsystemtap ];
+
+  propagatedBuildInputs = [ libxkbcommon ];
+
+  meta = with stdenv.lib; {
+    description = "The Mir compositor";
+    longDescription = ''
+      Mir is set of libraries for building Wayland based shells. Mir simplifies the
+      complexity that shell authors need to deal with: it provides a stable, well
+      tested and performant platform with touch, mouse and tablet input, multi-display
+      capability and secure client-server communications.
+    '';
+    homepage = "https://mir-server.io/";
+    license = with licenses; [ gpl2Only gpl3Only lgpl2Only lgpl3Only ];
+    maintainers = with maintainers; [ OPNA2608 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c106832f6c3c..882f1c8fcc27 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23114,6 +23114,9 @@ in
 
   mailspring = callPackage ../applications/networking/mailreaders/mailspring {};
 
+  mir_1 = callPackage ../applications/window-managers/mir/1.x.nix { };
+  mir = callPackage ../applications/window-managers/mir { };
+
   mm = callPackage ../applications/networking/instant-messengers/mm { };
 
   mm-common = callPackage ../development/libraries/mm-common { };
