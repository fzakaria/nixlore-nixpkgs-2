From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gegl_0_4: add patch for CVE-2021-45463
Date: Tue, 28 Dec 2021 15:09:00 +0000
Message-ID: <152460.patch.8730eba0ff95@nixpkgs.nixlore.dev>
In-Reply-To: <152460@nixpkgs.nixlore.dev>
References: <152460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152460/commits/8730eba0ff9501a347d4924fad844f50586802b3
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gegl/4.0.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/gegl/4.0.nix b/pkgs/development/libraries/gegl/4.0.nix
index 11f4f070c08f..736494f9c17c 100644
--- a/pkgs/development/libraries/gegl/4.0.nix
+++ b/pkgs/development/libraries/gegl/4.0.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchurl
+, fetchpatch
 , pkg-config
 , vala
 , gobject-introspection
@@ -46,6 +47,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-wRJ4LPQJaWniMhfM36vkIoTjXVQ1/wxD1A5McPrsqN0=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2021-45463.patch";
+      url = "https://gitlab.gnome.org/GNOME/gegl/-/commit/bfce470f0f2f37968862129d5038b35429f2909b.patch";
+      sha256 = "0nvgn7hfw6pia19xqp51mkp9nh730v19ha050dz0algnrk3ngakp";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     gettext
