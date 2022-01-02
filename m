From: "Jonas Bucher" <j.bucher.mn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pywm: init at 0.2
Date: Sun, 02 Jan 2022 21:28:08 +0000
Message-ID: <153264.patch.f2504bc8dc3c@nixpkgs.nixlore.dev>
In-Reply-To: <153264@nixpkgs.nixlore.dev>
References: <153264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153264/commits/f2504bc8dc3cc3a49deccecbe0c860a4160d2423
X-GitHub-Login: jbuchermn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 .../python-modules/pywm/default.nix           | 90 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 98 insertions(+)
 create mode 100644 pkgs/development/python-modules/pywm/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c78ac6d69b43..26f19acb46eb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5380,6 +5380,12 @@
     githubId = 221929;
     name = "Jean-Baptiste Giraudeau";
   };
+  jbuchermn = {
+    email = "j.bucher.mn@gmail.com";
+    github = "jbuchermn";
+    githubId = 23573451;
+    name = "Jonas Bucher";
+  };
   jceb = {
     name = "jceb";
     email = "jceb@e-jc.de";
diff --git a/pkgs/development/python-modules/pywm/default.nix b/pkgs/development/python-modules/pywm/default.nix
new file mode 100644
index 000000000000..a4a701a6aec2
--- /dev/null
+++ b/pkgs/development/python-modules/pywm/default.nix
@@ -0,0 +1,90 @@
+{ lib,
+fetchFromGitHub,
+python3Packages,
+meson_0_60,
+ninja,
+pkg-config,
+wayland-scanner,
+glslang,
+libGL,
+wayland,
+wayland-protocols,
+libinput,
+libxkbcommon,
+mesa,
+pixman,
+seatd,
+vulkan-loader,
+xorg,
+libpng,
+libcap,
+ffmpeg,
+xwayland
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "pywm";
+  version = "0.2";
+
+  src = fetchFromGitHub {
+    owner = "jbuchermn";
+    repo = "pywm";
+    fetchSubmodules = true;
+    rev = "89f8de6";
+    sha256= "sha256-UOBlV/I3f9XLHeKnF9EOYN7XpcHDpNC01mvRHOWJ4TQ=";
+  };
+
+  nativeBuildInputs = [
+    meson_0_60
+    ninja
+    pkg-config
+    wayland-scanner
+    glslang
+  ];
+
+  preBuild = "cd ..";
+
+  buildInputs = [
+    libGL
+    wayland
+    wayland-protocols
+    libinput
+    libxkbcommon
+    pixman
+    xorg.xcbutilwm
+    xorg.xcbutilrenderutil
+    xorg.xcbutilerrors
+    xorg.xcbutilimage
+    xorg.libX11
+    mesa
+    seatd
+    xwayland
+    vulkan-loader
+
+    libpng
+    ffmpeg
+    libcap
+  ];
+
+  propagatedBuildInputs = [
+    python3Packages.imageio
+    python3Packages.numpy
+    python3Packages.pycairo
+    python3Packages.evdev
+    python3Packages.matplotlib
+  ];
+
+  LC_ALL = "en_US.UTF-8";
+
+  meta =  with lib; {
+    description = "Wayland compositor core";
+    longDescription = ''
+      Python based Wayland compositor library based on wlroots.
+      Backend for the compositor newm.
+    '';
+    homepage = "https://github.com/jbuchermn/pywm";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ jbuchermn ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7deb5366ec85..8e03e2afd50f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34212,4 +34212,6 @@ with pkgs;
   };
 
   zthrottle = callPackage ../tools/misc/zthrottle { };
+
+  pywm = callPackage ../development/python-modules/pywm {};
 }
