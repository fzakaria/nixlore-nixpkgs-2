From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] buildFHSUserEnv: lint extraneous line continuations
Date: Wed, 02 Feb 2022 22:26:24 +0000
Message-ID: <157907.patch.9c4174e4b9bb@nixpkgs.nixlore.dev>
In-Reply-To: <157907@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907/commits/9c4174e4b9bb3d5b65e23b2c543d96a93fe37edb
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-fhs-userenv-bubblewrap/default.nix  | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
index e9c3bc75ec4d..b3d5e3a1dff8 100644
--- a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
@@ -176,16 +176,16 @@ let
       # settled on being mounting one via bwrap.
       # Also, the cache needs to go to both 32 and 64 bit glibcs, for games
       # of both architectures to work.
-      --tmpfs ${glibc}/etc \
-      --symlink /etc/ld.so.conf ${glibc}/etc/ld.so.conf \
-      --symlink /etc/ld.so.cache ${glibc}/etc/ld.so.cache \
-      --ro-bind ${glibc}/etc/rpc ${glibc}/etc/rpc \
-      --remount-ro ${glibc}/etc \
-      --tmpfs ${pkgsi686Linux.glibc}/etc \
-      --symlink /etc/ld.so.conf ${pkgsi686Linux.glibc}/etc/ld.so.conf \
-      --symlink /etc/ld.so.cache ${pkgsi686Linux.glibc}/etc/ld.so.cache \
-      --ro-bind ${pkgsi686Linux.glibc}/etc/rpc ${pkgsi686Linux.glibc}/etc/rpc \
-      --remount-ro ${pkgsi686Linux.glibc}/etc \
+      --tmpfs ${glibc}/etc
+      --symlink /etc/ld.so.conf ${glibc}/etc/ld.so.conf
+      --symlink /etc/ld.so.cache ${glibc}/etc/ld.so.cache
+      --ro-bind ${glibc}/etc/rpc ${glibc}/etc/rpc
+      --remount-ro ${glibc}/etc
+      --tmpfs ${pkgsi686Linux.glibc}/etc
+      --symlink /etc/ld.so.conf ${pkgsi686Linux.glibc}/etc/ld.so.conf
+      --symlink /etc/ld.so.cache ${pkgsi686Linux.glibc}/etc/ld.so.cache
+      --ro-bind ${pkgsi686Linux.glibc}/etc/rpc ${pkgsi686Linux.glibc}/etc/rpc
+      --remount-ro ${pkgsi686Linux.glibc}/etc
       ${etcBindFlags}
       "''${ro_mounts[@]}"
       "''${graphics_share[@]}"
