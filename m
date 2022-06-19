From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] wlogout: fix cross-compilation to aarch64
Date: Sun, 19 Jun 2022 15:21:31 +0000
Message-ID: <178255.patch.a6c471e27984@nixpkgs.nixlore.dev>
In-Reply-To: <178255@nixpkgs.nixlore.dev>
References: <178255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178255/commits/a6c471e279841d9e759f881167090bcca3bc0d86
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlogout/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/wl/wlogout/package.nix b/pkgs/by-name/wl/wlogout/package.nix
index 0107dbad89ba..84ccda8d22b2 100644
--- a/pkgs/by-name/wl/wlogout/package.nix
+++ b/pkgs/by-name/wl/wlogout/package.nix
@@ -64,6 +64,16 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace main.c \
       --replace "/etc/wlogout" "$out/etc/wlogout"
+
+    # aarch64 build (cross-compilation) fails with -Werror like this:
+    # aarch64-unknown-linux-gnu-gcc ... -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Werror -std=c11 -Wno-unused-parameter -Wno-unused-result -Wno-missing-braces -MD -MQ wlogout.p/main.c.o -MF wlogout.p/main.c.o.d -o wlogout.p/main.c.o -c ../main.c
+    # ../main.c: In function 'set_fullscreen':
+    # ../main.c:499:17: error: unused variable 'mon' [-Werror=unused-variable]
+    # 499 |     GdkMonitor *mon = gdk_display_get_monitor(gdk_display_get_default(), monitor);
+    #     |                 ^~~
+    # cc1: all warnings being treated as errors
+    substituteInPlace meson.build \
+      --replace-warn "werror=true" "werror=false"
   '';
 
   passthru = {
