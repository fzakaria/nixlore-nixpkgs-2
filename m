From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-plugins-good: Fix matroska security issues
Date: Wed, 28 Apr 2021 23:18:09 +0000
Message-ID: <121099.patch.92243feccd32@nixpkgs.nixlore.dev>
In-Reply-To: <121099@nixpkgs.nixlore.dev>
References: <121099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121099/commits/92243feccd32d14bdb28709937186d54312fbc56
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply patches for these two issues:

- heap corruption when parsing certain malformed Matroska files.
- access already-freed memory in error code paths when demuxing certain malformed Matroska files.

Fixes: CVE-2021-3497, CVE-2021-3498
---
 .../libraries/gstreamer/good/default.nix        | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index 09ff38d6fe21..4b66be2726ad 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , fetchurl
+, fetchpatch
 , meson
 , ninja
 , pkgconfig
@@ -55,7 +56,21 @@ stdenv.mkDerivation rec {
     sha256 = "0pzq565ijl5z3mphvix34878m7hck6a58rdpj7sp7rixwwzkm8nk";
   };
 
-  patches = [ ./fix_pkgconfig_includedir.patch ];
+  patches = [
+    ./fix_pkgconfig_includedir.patch
+    (fetchpatch {
+      # https://gstreamer.freedesktop.org/security/sa-2021-0002.html
+      name = "CVE-2021-3497.patch";
+      url = "https://gitlab.freedesktop.org/gstreamer/gst-plugins-good/-/commit/9181191511f9c0be6a89c98b311f49d66bd46dc3.patch";
+      sha256 = "10dvfxrw7l3gflk9fzn5x18vkj4080dfkjnzldc12r5mnl37qdz8";
+    })
+    (fetchpatch {
+      # https://gstreamer.freedesktop.org/security/sa-2021-0003.html
+      name = "CVE-2021-3498.patch";
+      url = "https://gitlab.freedesktop.org/gstreamer/gst-plugins-good/-/commit/02174790726dd20a5c73ce2002189bf240ad4fe0.patch";
+      sha256 = "1sygia6z0yv5grzii6z9bviwi6rm6br3xjr0cnffsji6z943d7vc";
+    })
+  ];
 
   nativeBuildInputs = [
     pkgconfig
