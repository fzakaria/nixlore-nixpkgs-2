From: "Jaka Hudoklin" <jaka@x-truder.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sommelier: init at 2020-08-10-be4e16f
Date: Thu, 20 Aug 2020 20:47:10 +0000
Message-ID: <95874.patch.f08e7f3a9585@nixpkgs.nixlore.dev>
In-Reply-To: <95874@nixpkgs.nixlore.dev>
References: <95874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95874/commits/f08e7f3a9585b8c243b7f2066a0893a0dd388de0
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/sommelier/default.nix | 54 +++++++++++++++++++++
 pkgs/tools/wayland/sommelier/virtwl.h    | 60 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 3 files changed, 116 insertions(+)
 create mode 100644 pkgs/tools/wayland/sommelier/default.nix
 create mode 100644 pkgs/tools/wayland/sommelier/virtwl.h

diff --git a/pkgs/tools/wayland/sommelier/default.nix b/pkgs/tools/wayland/sommelier/default.nix
new file mode 100644
index 000000000000..2db5ec7e046b
--- /dev/null
+++ b/pkgs/tools/wayland/sommelier/default.nix
@@ -0,0 +1,54 @@
+{ stdenv, fetchgit
+, meson, ninja, pkgconfig
+, systemd, libxkbcommon, wayland, wayland-protocols
+, pixman, mesa, libX11
+, xwayland
+, scdoc, buildDocs ? true
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sommelier";
+  version = "2020-08-10-${builtins.substring 0 7 rev}";
+  rev = "be4e16feb380360cabbb5d6199a09592ecaf4a42";
+
+  src = fetchgit {
+    url = "https://chromium.googlesource.com/chromiumos/platform2";
+    inherit rev;
+    sha256 = "rl1O/8YggO5UIKKASiZjtH18QGjza8ea3VGE4Hnefug=";
+  };
+  setSourceRoot="sourceRoot=$(echo platform2-*/vm_tools/sommelier)";
+
+  nativeBuildInputs = [ pkgconfig meson ninja ]
+    ++ stdenv.lib.optional buildDocs scdoc;
+
+  buildInputs = [
+    systemd libxkbcommon wayland wayland-protocols
+    pixman mesa libX11
+  ];
+
+  mesonFlags = [
+    "-Dxwayland_path=${xwayland}/bin/Xwayland"
+    "-Dpeer_cmd_prefix=${placeholder "out"}/bin/sommelier"
+    "-Dxwayland_gl_driver_path=/run/opengl-driver/lib/dri"
+    "-Dxwayland_shm_driver=noop"
+    "-Dshm_driver=noop"
+  ];
+
+  NIX_CFLAGS_COMPILE = ["-DVIRTWL_DEVICE=NULL"];
+
+  postPatch = ''
+    mkdir linux
+    cp ${./virtwl.h} linux/virtwl.h
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "Nested Wayland compositor with support for X11 forwarding";
+    homepage    = "https://chromium.googlesource.com/chromiumos/platform2/+/HEAD/vm_tools/sommelier";
+    license     = licenses.bsd2;
+    platforms   = platforms.linux;
+    maintainers = with maintainers; [ offline ];
+  };
+}
+
diff --git a/pkgs/tools/wayland/sommelier/virtwl.h b/pkgs/tools/wayland/sommelier/virtwl.h
new file mode 100644
index 000000000000..3318717dbc07
--- /dev/null
+++ b/pkgs/tools/wayland/sommelier/virtwl.h
@@ -0,0 +1,60 @@
+#ifndef _LINUX_VIRTWL_H
+#define _LINUX_VIRTWL_H
+
+#include <asm/ioctl.h>
+#include <linux/types.h>
+
+#define VIRTWL_SEND_MAX_ALLOCS 28
+
+#define VIRTWL_IOCTL_BASE 'w'
+#define VIRTWL_IO(nr) 		_IO(VIRTWL_IOCTL_BASE,nr)
+#define VIRTWL_IOR(nr,type)	_IOR(VIRTWL_IOCTL_BASE,nr,type)
+#define VIRTWL_IOW(nr,type)	_IOW(VIRTWL_IOCTL_BASE,nr,type)
+#define VIRTWL_IOWR(nr,type)	_IOWR(VIRTWL_IOCTL_BASE,nr,type)
+
+enum virtwl_ioctl_new_type {
+	VIRTWL_IOCTL_NEW_CTX, /* open a new wayland connection context */
+	VIRTWL_IOCTL_NEW_ALLOC, /* create a new virtwl shm allocation */
+	VIRTWL_IOCTL_NEW_PIPE_READ, /* create a new virtwl pipe that is readable via the returned fd */
+	VIRTWL_IOCTL_NEW_PIPE_WRITE, /* create a new virtwl pipe that is writable via the returned fd */
+	VIRTWL_IOCTL_NEW_DMABUF, /* create a new virtwl dmabuf that is writable via the returned fd */
+};
+
+struct virtwl_ioctl_new {
+	__u32 type; /* VIRTWL_IOCTL_NEW_* */
+	int fd; /* return fd */
+	__u32 flags; /* currently always 0 */
+	union {
+		__u32 size; /* size of allocation if type == VIRTWL_IOCTL_NEW_ALLOC */
+		struct {
+			__u32 width; /* width in pixels */
+			__u32 height; /* height in pixels */
+			__u32 format; /* fourcc format */
+			__u32 stride0; /* return stride0 */
+			__u32 stride1; /* return stride1 */
+			__u32 stride2; /* return stride2 */
+			__u32 offset0; /* return offset0 */
+			__u32 offset1; /* return offset1 */
+			__u32 offset2; /* return offset2 */
+		} dmabuf;
+	};
+};
+
+struct virtwl_ioctl_txn {
+	int fds[VIRTWL_SEND_MAX_ALLOCS];
+	__u32 len;
+	__u8 data[0];
+};
+
+struct virtwl_ioctl_dmabuf_sync {
+	__u32 flags; /* synchronization flags (see dma-buf.h) */
+};
+
+#define VIRTWL_IOCTL_NEW VIRTWL_IOWR(0x00, struct virtwl_ioctl_new)
+#define VIRTWL_IOCTL_SEND VIRTWL_IOR(0x01, struct virtwl_ioctl_txn)
+#define VIRTWL_IOCTL_RECV VIRTWL_IOW(0x02, struct virtwl_ioctl_txn)
+#define VIRTWL_IOCTL_DMABUF_SYNC VIRTWL_IOR(0x03, \
+					    struct virtwl_ioctl_dmabuf_sync)
+
+
+#endif /* _LINUX_VIRTWL_H */
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9380fa235d9a..143f065fc69f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6938,6 +6938,8 @@ in
 
   solvespace = callPackage ../applications/graphics/solvespace { };
 
+  sommelier = callPackage ../tools/wayland/sommelier { };
+
   sonarr = callPackage ../servers/sonarr { };
 
   sonata = callPackage ../applications/audio/sonata { };
