From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] default-crate-overrides: remove two crates that are probably irrelevant
Date: Wed, 27 Oct 2021 20:30:02 +0000
Message-ID: <143222.patch.5df2d4d34571@nixpkgs.nixlore.dev>
In-Reply-To: <143222@nixpkgs.nixlore.dev>
References: <143222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143222/commits/5df2d4d34571132a193d6367ed2ececb503d11c6
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default-crate-overrides.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index 595050c04e0c..841cad09efa1 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -12,7 +12,6 @@
 , dbus-glib
 , gdk-pixbuf
 , cairo
-, python2
 , python3
 , libsodium
 , postgresql
@@ -170,10 +169,6 @@ in
     crateBin = [{ name = "rink"; path = "src/bin/rink.rs"; }];
   };
 
-  sdl2-sys = attr: {
-    nativeBuildInputs = [ curl ];
-  };
-
   security-framework-sys = attr: {
     propagatedBuildInputs = [ Security ];
   };
@@ -217,10 +212,6 @@ in
     buildInputs = [ freetype ];
   };
 
-  skia-bindings = attrs: {
-    nativeBuildInputs = [ python2 ];
-  };
-
   thrussh-libsodium = attrs: {
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ libsodium ];
