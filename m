From: "Gabriel Arazas" <foo.dogsquared@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fedora-backgrounds.f36: init at 36.1.2
Date: Mon, 11 Jul 2022 13:10:15 +0000
Message-ID: <181102.patch.1a44f91f27de@nixpkgs.nixlore.dev>
In-Reply-To: <181102@nixpkgs.nixlore.dev>
References: <181102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181102/commits/1a44f91f27de0c50dafb85e39eaeb2876eaf1132
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/fedora-backgrounds/default.nix       |  9 +++++++++
 .../misc/fedora-backgrounds/f36-fix-xfce-path.patch | 13 +++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/data/misc/fedora-backgrounds/f36-fix-xfce-path.patch

diff --git a/pkgs/data/misc/fedora-backgrounds/default.nix b/pkgs/data/misc/fedora-backgrounds/default.nix
index 3089e721a7c9..6fc82329c47d 100644
--- a/pkgs/data/misc/fedora-backgrounds/default.nix
+++ b/pkgs/data/misc/fedora-backgrounds/default.nix
@@ -31,4 +31,13 @@ in {
     patches = [ ./f34-fix-xfce-path.patch ];
   };
 
+  f36 = fedoraBackground rec {
+    version = "36.1.2";
+    src = fetchurl {
+      url = "https://github.com/fedoradesign/backgrounds/releases/download/v${version}/f${lib.versions.major version}-backgrounds-${version}.tar.xz";
+      hash = "sha256-DZr1YHltojl02X/3sErqB/29JBDy/7lDZKnHD+KouHc=";
+    };
+    # Fix broken symlinks in the Xfce background directory.
+    patches = [ ./f36-fix-xfce-path.patch ];
+  };
 }
diff --git a/pkgs/data/misc/fedora-backgrounds/f36-fix-xfce-path.patch b/pkgs/data/misc/fedora-backgrounds/f36-fix-xfce-path.patch
new file mode 100644
index 000000000000..3a1526c25582
--- /dev/null
+++ b/pkgs/data/misc/fedora-backgrounds/f36-fix-xfce-path.patch
@@ -0,0 +1,13 @@
+diff --git a/default/Makefile b/default/Makefile
+index 7207745..35c823a 100644
+--- a/default/Makefile
++++ b/default/Makefile
+@@ -1,7 +1,7 @@
+ WP_NAME=f36
+ WP_BIGNAME=F36
+ WP_DIR=$(DESTDIR)/usr/share/backgrounds/$(WP_NAME)
+-WP_DIR_LN=/usr/share/backgrounds/$(WP_NAME)
++WP_DIR_LN=$(DESTDIR)/usr/share/backgrounds/$(WP_NAME)
+ GNOME_BG_DIR=$(DESTDIR)/usr/share/gnome-background-properties
+ KDE_BG_DIR=$(DESTDIR)/usr/share/wallpapers
+ MATE_BG_DIR=$(DESTDIR)/usr/share/mate-background-properties
