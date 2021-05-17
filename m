From: =?utf-8?q?Eduardo_S=C3=A1nchez_Mu=C3=B1oz?= <esm@eduardosm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnomeExtensions.topicons-plus: enable GNOME 40 compatibility
Date: Mon, 17 May 2021 18:20:45 +0000
Message-ID: <123392.patch.e1b2a44f5d74@nixpkgs.nixlore.dev>
In-Reply-To: <123392@nixpkgs.nixlore.dev>
References: <123392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123392/commits/e1b2a44f5d74848d0e6008cf03b051b1bc7dd3af
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/topicons-plus/default.nix         | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/extensions/topicons-plus/default.nix b/pkgs/desktops/gnome/extensions/topicons-plus/default.nix
index 084548e1a105..a8f6c7c67648 100644
--- a/pkgs/desktops/gnome/extensions/topicons-plus/default.nix
+++ b/pkgs/desktops/gnome/extensions/topicons-plus/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, glib, gettext }:
+{ lib, stdenv, fetchFromGitHub, fetchpatch, glib, gettext }:
 
 stdenv.mkDerivation rec {
   pname = "gnome-shell-extension-topicons-plus";
@@ -11,6 +11,14 @@ stdenv.mkDerivation rec {
     sha256 = "1p3jlvs4zgnrvy8am7myivv4rnnshjp49kg87rd22qqyvcz51ykr";
   };
 
+  patches = [
+    # GNOME 40 compatibility (from https://github.com/phocean/TopIcons-plus/pull/156)
+    (fetchpatch {
+      url = "https://github.com/phocean/TopIcons-plus/commit/98cd17aa324a031e2ee3d344582dfdafd1e4642f.diff";
+      sha256 = "1c2j0yy7zbn6jzpqkla150gxlhgfz85y2rscx9vz7cgyzdl0q112";
+    })
+  ];
+
   buildInputs = [ glib ];
 
   nativeBuildInputs = [ gettext ];
