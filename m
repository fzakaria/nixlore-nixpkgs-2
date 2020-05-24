From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/36] squeekboard: removed libcroco
Date: Sun, 24 May 2020 10:51:48 +0000
Message-ID: <88767.patch.dba5155785cd@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/dba5155785cd5fef74aedc443f0fd07b219dbfa6
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/squeekboard/default.nix         |  5 ++++-
 .../misc/squeekboard/rm-dep-libcroco.patch             | 10 ++++++++++
 2 files changed, 14 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/misc/squeekboard/rm-dep-libcroco.patch

diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
index b7bece5dcb09..99a383f994bc 100644
--- a/pkgs/applications/misc/squeekboard/default.nix
+++ b/pkgs/applications/misc/squeekboard/default.nix
@@ -50,11 +50,14 @@ rustPlatform.buildRustPackage rec {
     gnome3.gnome-desktop
     wayland
     wayland-protocols
-    libcroco
     libxml2
     libxkbcommon
   ];
 
+  patches = [
+    ./rm-dep-libcroco.patch
+  ];
+
   cargoSha256 = "1fkhj4i2l2hdk9wvld6ryvnm1mxfwx3s555r7n42pg9f5namn1sr";
 
   NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
diff --git a/pkgs/applications/misc/squeekboard/rm-dep-libcroco.patch b/pkgs/applications/misc/squeekboard/rm-dep-libcroco.patch
new file mode 100644
index 000000000000..988c760cd243
--- /dev/null
+++ b/pkgs/applications/misc/squeekboard/rm-dep-libcroco.patch
@@ -0,0 +1,10 @@
+--- a/src/meson.build	2020-05-24 15:53:24.899954937 +0200
++++ b/src/meson.build"	2020-05-24 15:54:25.666123150 +0200
+@@ -38,7 +38,6 @@
+   dependency('gio-2.0', version: '>=2.26.0'),
+   dependency('gnome-desktop-3.0', version: '>=3.0'),
+   dependency('gtk+-3.0', version: '>=3.0'),
+-  dependency('libcroco-0.6'),
+   dependency('wayland-client', version: '>=1.14'),
+   dependency('xkbcommon'),
+   cc.find_library('m'),
