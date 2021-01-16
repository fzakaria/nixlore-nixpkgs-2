From: "Jonathan Strickland" <djanatyn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] linuxPackages.gvusb2: init at 2020-07-27-unstable
Date: Sat, 16 Jan 2021 19:08:33 +0000
Message-ID: <109560.patch.a621e9e5a8e6@nixpkgs.nixlore.dev>
In-Reply-To: <109560@nixpkgs.nixlore.dev>
References: <109560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109560/commits/a621e9e5a8e68fad2098f457fd9291b17a42d798
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/gvusb2/Makefile.patch  | 17 ++++++++
 pkgs/os-specific/linux/gvusb2/default.nix     | 39 +++++++++++++++++++
 .../linux/gvusb2/vfl_type_grabber.patch       | 13 +++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 71 insertions(+)
 create mode 100644 pkgs/os-specific/linux/gvusb2/Makefile.patch
 create mode 100644 pkgs/os-specific/linux/gvusb2/default.nix
 create mode 100644 pkgs/os-specific/linux/gvusb2/vfl_type_grabber.patch

diff --git a/pkgs/os-specific/linux/gvusb2/Makefile.patch b/pkgs/os-specific/linux/gvusb2/Makefile.patch
new file mode 100644
index 000000000000..02f512f2deee
--- /dev/null
+++ b/pkgs/os-specific/linux/gvusb2/Makefile.patch
@@ -0,0 +1,17 @@
+diff --git a/Makefile b/Makefile
+index e666392..e1a341b 100644
+--- a/Makefile
++++ b/Makefile
+@@ -3,8 +3,10 @@ obj-m += gvusb2-sound.o gvusb2-video.o
+ gvusb2-sound-y := gvusb2-snd.o gvusb2-core.o
+ gvusb2-video-y := gvusb2-vid.o gvusb2-v4l2.o gvusb2-core.o gvusb2-i2c.o
+ 
++KERNEL_SOURCE_DIR := /lib/modules/$(shell uname -r)/build
++
+ all:
+-	make -C /lib/modules/$(shell uname -r)/build M=$(PWD) modules
++	make -C $(KERNEL_SOURCE_DIR) M=$(PWD) modules
+ 
+ clean:
+-	make -C /lib/modules/$(shell uname -r)/build M=$(PWD) clean
++	make -C $(KERNEL_SOURCE_DIR) M=$(PWD) clean
diff --git a/pkgs/os-specific/linux/gvusb2/default.nix b/pkgs/os-specific/linux/gvusb2/default.nix
new file mode 100644
index 000000000000..b795341fdeb6
--- /dev/null
+++ b/pkgs/os-specific/linux/gvusb2/default.nix
@@ -0,0 +1,39 @@
+{ lib, stdenv, fetchFromGitHub, kernel, kmod }:
+
+let
+  kerneldir = "lib/modules/${kernel.modDirVersion}";
+in stdenv.mkDerivation rec {
+  pname = "gvusb2";
+  version = "2020-07-27-unstable";
+
+  src = fetchFromGitHub {
+    owner = "Isaac-Lozano";
+    repo = pname;
+    rev = "811fb0f6ee4ef62e0e346a293bb5e3b61ad10b7d";
+    sha256 = "0sxspwizcpd6a63awnd6czxylp48rw3h22mf8hf0gh514gklyy5a";
+  };
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  makeFlags = [
+    "KERNEL_SOURCE_DIR=${kernel.dev}/${kerneldir}/build"
+    "INSTALL_MOD_PATH=$(out)"
+  ];
+
+  patches = with lib; [
+    ./Makefile.patch
+  ] ++ (optional (versionOlder kernel.version "5.7") ./vfl_type_grabber.patch);
+
+  installPhase = ''
+    install -D {,$out/${kerneldir}/extra/}gvusb2-sound.ko
+    install -D {,$out/${kerneldir}/extra/}gvusb2-video.ko
+  '';
+
+  meta = with lib; {
+    description = "A linux driver for the IO-DATA GV-USB2 SD capture device";
+    homepage = "https://github.com/Isaac-Lozano/GV-USB2-Driver";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ djanatyn ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/os-specific/linux/gvusb2/vfl_type_grabber.patch b/pkgs/os-specific/linux/gvusb2/vfl_type_grabber.patch
new file mode 100644
index 000000000000..9aacd9dcb06f
--- /dev/null
+++ b/pkgs/os-specific/linux/gvusb2/vfl_type_grabber.patch
@@ -0,0 +1,13 @@
+diff --git a/gvusb2-v4l2.c b/gvusb2-v4l2.c
+index 4723b52..af1d95e 100644
+--- a/gvusb2-v4l2.c
++++ b/gvusb2-v4l2.c
+@@ -663,7 +663,7 @@ int gvusb2_video_register(struct gvusb2_vid *dev)
+ 		dev->standard);
+ 
+ 	video_set_drvdata(&dev->vdev, dev);
+-	ret = video_register_device(&dev->vdev, VFL_TYPE_VIDEO, -1);
++	ret = video_register_device(&dev->vdev, VFL_TYPE_GRABBER, -1);
+ 	if (ret < 0)
+ 		return ret;
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 355df6b465fb..bdceac1ba0fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19149,6 +19149,8 @@ in
 
     gcadapter-oc-kmod = callPackage ../os-specific/linux/gcadapter-oc-kmod { };
 
+    gvusb2 = callPackage ../os-specific/linux/gvusb2 {};
+
     hyperv-daemons = callPackage ../os-specific/linux/hyperv-daemons { };
 
     e1000e = if lib.versionOlder kernel.version "4.10" then  callPackage ../os-specific/linux/e1000e {} else null;
