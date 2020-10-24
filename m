From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libslirp: fix darwin build
Date: Sat, 24 Oct 2020 23:07:30 +0000
Message-ID: <101608.patch.fdd6de0ab1de@nixpkgs.nixlore.dev>
In-Reply-To: <101608@nixpkgs.nixlore.dev>
References: <101608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101608/commits/fdd6de0ab1de379444de95c791610c0a074afc9b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libslirp/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libslirp/default.nix b/pkgs/development/libraries/libslirp/default.nix
index 0413d8a8abc4..6f51a314a23c 100644
--- a/pkgs/development/libraries/libslirp/default.nix
+++ b/pkgs/development/libraries/libslirp/default.nix
@@ -4,6 +4,7 @@
 , ninja
 , pkg-config
 , glib
+, fetchpatch
 }:
 
 stdenv.mkDerivation rec {
@@ -18,6 +19,14 @@ stdenv.mkDerivation rec {
     sha256 = "0pzgjj2x2vrjshrzrl2x39xp5lgwg4b4y9vs8xvadh1ycl10v3fv";
   };
 
+  patches = [
+    # fix meson.build on darwin
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/slirp/libslirp/-/commit/9f82a47b81f2864422b82c1e40e51a2ed9c6ac32.patch";
+      sha256 = "13mfhfi6scchy9l9ri4cvvic1i0jh0mwcv0pkvrf667wzllsjxll";
+    })
+  ];
+
   nativeBuildInputs = [ meson ninja pkg-config ];
 
   buildInputs = [ glib ];
@@ -31,6 +40,6 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.freedesktop.org/slirp/libslirp";
     license = licenses.bsd3;
     maintainers = with maintainers; [ orivej ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
