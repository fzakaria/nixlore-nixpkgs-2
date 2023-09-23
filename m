From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] erofs-utils: enable running on darwin
Date: Sat, 23 Sep 2023 17:31:12 +0000
Message-ID: <256937.patch.a9bffadff86e@nixpkgs.nixlore.dev>
In-Reply-To: <256937@nixpkgs.nixlore.dev>
References: <256937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256937/commits/a9bffadff86e99ab4e471c95892b5b6c1798d6ee
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a3d60923a5427ad6a772270b040638ca44b8152e)
---
 .../os-specific/linux/erofs-utils/default.nix | 25 -----------------
 .../tools/filesystems/erofs-utils/default.nix | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +--
 3 files changed, 30 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/erofs-utils/default.nix
 create mode 100644 pkgs/tools/filesystems/erofs-utils/default.nix

diff --git a/pkgs/os-specific/linux/erofs-utils/default.nix b/pkgs/os-specific/linux/erofs-utils/default.nix
deleted file mode 100644
index d84edfc56d95..000000000000
--- a/pkgs/os-specific/linux/erofs-utils/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, stdenv, fetchurl, autoreconfHook, pkg-config, fuse, libuuid, lz4 }:
-
-stdenv.mkDerivation rec {
-  pname = "erofs-utils";
-  version = "1.6";
-  outputs = [ "out" "man" ];
-
-  src = fetchurl {
-    url =
-      "https://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs-utils.git/snapshot/erofs-utils-${version}.tar.gz";
-    sha256 = "sha256-2/Gtrv8buFMrKacsip4ZGTjJOJlGdw3HY9PFnm8yBXE=";
-  };
-
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
-  buildInputs = [ fuse libuuid lz4 ];
-
-  configureFlags = [ "--enable-fuse" ];
-
-  meta = with lib; {
-    description = "Userspace utilities for linux-erofs file system";
-    license = with licenses; [ gpl2Plus ];
-    maintainers = with maintainers; [ ehmry ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/tools/filesystems/erofs-utils/default.nix b/pkgs/tools/filesystems/erofs-utils/default.nix
new file mode 100644
index 000000000000..a10addbfa51e
--- /dev/null
+++ b/pkgs/tools/filesystems/erofs-utils/default.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchurl, autoreconfHook, pkg-config, fuse, util-linux, lz4
+, fuseSupport ? stdenv.isLinux
+}:
+
+stdenv.mkDerivation rec {
+  pname = "erofs-utils";
+  version = "1.6";
+  outputs = [ "out" "man" ];
+
+  src = fetchurl {
+    url =
+      "https://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs-utils.git/snapshot/erofs-utils-${version}.tar.gz";
+    sha256 = "sha256-2/Gtrv8buFMrKacsip4ZGTjJOJlGdw3HY9PFnm8yBXE=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  buildInputs = [ util-linux lz4 ]
+    ++ lib.optionals fuseSupport [ fuse ];
+
+  configureFlags = lib.optionals fuseSupport [ "--enable-fuse" ];
+
+  meta = with lib; {
+    description = "Userspace utilities for linux-erofs file system";
+    license = with licenses; [ gpl2Plus ];
+    maintainers = with maintainers; [ ehmry nikstur ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 36fcb184e2de..59611804569d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7050,6 +7050,8 @@ with pkgs;
 
   ecmtools = callPackage ../tools/cd-dvd/ecm-tools { };
 
+  erofs-utils = callPackage ../tools/filesystems/erofs-utils { };
+
   e2tools = callPackage ../tools/filesystems/e2tools { };
 
   e2fsprogs = callPackage ../tools/filesystems/e2fsprogs { };
@@ -26731,8 +26733,6 @@ with pkgs;
 
   dstat = callPackage ../os-specific/linux/dstat { };
 
-  erofs-utils = callPackage ../os-specific/linux/erofs-utils { };
-
   evdev-proto = callPackage ../os-specific/bsd/freebsd/evdev-proto { };
 
   fscryptctl = callPackage ../os-specific/linux/fscryptctl { };
