From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/88] dav1d: add patch for CVE-2023-32570
Date: Sun, 18 Jun 2023 16:11:24 +0000
Message-ID: <238445.patch.a4ae15ce62b3@nixpkgs.nixlore.dev>
In-Reply-To: <238445@nixpkgs.nixlore.dev>
References: <238445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238445/commits/a4ae15ce62b3da26efec520a961621cc030eacb1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dav1d/1.0.0-CVE-2023-32570.patch          | 23 +++++++++++++++++++
 pkgs/development/libraries/dav1d/default.nix  |  4 ++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/libraries/dav1d/1.0.0-CVE-2023-32570.patch

diff --git a/pkgs/development/libraries/dav1d/1.0.0-CVE-2023-32570.patch b/pkgs/development/libraries/dav1d/1.0.0-CVE-2023-32570.patch
new file mode 100644
index 000000000000..184977f719a5
--- /dev/null
+++ b/pkgs/development/libraries/dav1d/1.0.0-CVE-2023-32570.patch
@@ -0,0 +1,23 @@
+Based on upstream cf617fdae0b9bfabd27282854c8e81450d955efa, omitting one
+of the 3 fixed call sites because it doesn't exist in 1.0.0
+
+diff --git a/src/thread_task.c b/src/thread_task.c
+index 53aa41e..cd85b1c 100644
+--- a/src/thread_task.c
++++ b/src/thread_task.c
+@@ -695,6 +695,7 @@ void *dav1d_worker_task(void *data) {
+                 if (!--f->task_thread.task_counter && f->task_thread.done[0] &&
+                     (!uses_2pass || f->task_thread.done[1]))
+                 {
++                    error = atomic_load(&f->task_thread.error);
+                     dav1d_decode_frame_exit(f, error == 1 ? DAV1D_ERR(EINVAL) :
+                                             error ? DAV1D_ERR(ENOMEM) : 0);
+                     f->n_tile_data = 0;
+@@ -811,6 +812,7 @@ void *dav1d_worker_task(void *data) {
+         if (!--f->task_thread.task_counter &&
+             f->task_thread.done[0] && (!uses_2pass || f->task_thread.done[1]))
+         {
++            error = atomic_load(&f->task_thread.error);
+             dav1d_decode_frame_exit(f, error == 1 ? DAV1D_ERR(EINVAL) :
+                                     error ? DAV1D_ERR(ENOMEM) : 0);
+             f->n_tile_data = 0;
diff --git a/pkgs/development/libraries/dav1d/default.nix b/pkgs/development/libraries/dav1d/default.nix
index 180480985ac7..a55c9eea1e8f 100644
--- a/pkgs/development/libraries/dav1d/default.nix
+++ b/pkgs/development/libraries/dav1d/default.nix
@@ -20,6 +20,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-RVr7NFVxY+6MBD8NV7eMW8TEWuCgcfqpula1o1VZe0o=";
   };
 
+  patches = [
+    ./1.0.0-CVE-2023-32570.patch
+  ];
+
   nativeBuildInputs = [ meson ninja nasm pkg-config ];
   # TODO: doxygen (currently only HTML and not build by default).
   buildInputs = [ xxHash ]
