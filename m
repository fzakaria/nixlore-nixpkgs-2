From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dasher: Fix build
Date: Fri, 14 May 2021 10:25:03 +0000
Message-ID: <122970.patch.05561665dc85@nixpkgs.nixlore.dev>
In-Reply-To: <122970@nixpkgs.nixlore.dev>
References: <122970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122970/commits/05561665dc85b84d6494917a162a33b065473609
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/accessibility/dasher/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/accessibility/dasher/default.nix b/pkgs/applications/accessibility/dasher/default.nix
index fe0d8fe86346..f5437c729e5a 100644
--- a/pkgs/applications/accessibility/dasher/default.nix
+++ b/pkgs/applications/accessibility/dasher/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub
+{ stdenv, lib, fetchFromGitHub, fetchpatch
 , autoreconfHook, pkg-config, wrapGAppsHook
 , glib, gtk3, expat, gnome-doc-utils, which
 , at-spi2-core, dbus
@@ -19,6 +19,14 @@ stdenv.mkDerivation {
     sha256 = "1r9xn966nx3pv2bidd6i3pxmprvlw6insnsb38zabmac609h9d9s";
   };
 
+  patches = [
+    # https://github.com/dasher-project/dasher/issues/180
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/dasher/commit/5eed251f9bb0bae10e2efe177e1054346c7347d1.patch";
+      sha256 = "sha256-wMmU1AY0ZL3u3k1IfUzg6ZyGdpNd7A8sWf8levf7rqY=";
+    })
+  ];
+
   prePatch = ''
     # tries to invoke git for something, probably fetching the ref
     echo "true" > build-aux/mkversion
