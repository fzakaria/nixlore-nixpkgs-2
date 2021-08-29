From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/37] avahi: fix static build
Date: Sun, 29 Aug 2021 17:59:41 +0000
Message-ID: <136107.patch.35b64cb063d3@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/35b64cb063d30abf4c04d8824bcc9c4dc63c6f0d
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/avahi/default.nix |  3 ++-
 pkgs/top-level/static.nix                    | 12 ++++++++++++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/avahi/default.nix b/pkgs/development/libraries/avahi/default.nix
index a52d1be566e6..83c5f7b3c22a 100644
--- a/pkgs/development/libraries/avahi/default.nix
+++ b/pkgs/development/libraries/avahi/default.nix
@@ -36,7 +36,8 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [ libdaemon dbus glib expat libiconv libevent ]
-    ++ (with perlPackages; [ perl XMLParser ])
+  ++ lib.optionals (!stdenv.hostPlatform.isStatic)
+      (with perlPackages; [ perl XMLParser ])
     ++ (lib.optional gtk3Support gtk3)
     ++ (lib.optional qt4Support qt4)
     ++ (lib.optional qt5Support qt5);
diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index c902f87dd22c..569e88b94a3c 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -80,6 +80,18 @@ self: super: let
 in rec {
   stdenv = foldl (flip id) super.stdenv staticAdapters;
 
+  avahi = super.avahi.overrideAttrs (old: {
+    buildInputs = (old.buildInputs or []) ++ [ super.musl ];
+    nativeBuildInputs = (old.nativeBuildInputs or []) ++
+      [ super.autoreconfHook ];
+    postPatch = (old.postPatch or "") + ''
+      substituteInPlace common/acx_pthread.m4 \
+        --replace '-shared -fPIC ' ""
+      substituteInPlace avahi-daemon/Makefile.am \
+        --replace 'install-data-local:' "disabled:"
+    '';
+  });
+
   boost = super.boost.override {
     # Don’t use new stdenv for boost because it doesn’t like the
     # --disable-shared flag
