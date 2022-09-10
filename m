From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] default-crate-overrides.nix: add graphene-sys
Date: Sat, 10 Sep 2022 02:01:06 +0000
Message-ID: <190605.patch.1d9e3171a4a5@nixpkgs.nixlore.dev>
In-Reply-To: <190605@nixpkgs.nixlore.dev>
References: <190605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190605/commits/1d9e3171a4a51581dc0b3eb0a221770b723953f0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default-crate-overrides.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index 48a14d4d607a..480e53ab7b72 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -33,6 +33,7 @@
 , udev
 , libevdev
 , alsa-lib
+, graphene
 , ...
 }:
 
@@ -170,6 +171,11 @@ in
     buildInputs = [ udev ];
   };
 
+  graphene-sys = attrs: {
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ graphene gobject-introspection ];
+  };
+
   nettle-sys = attrs: {
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ nettle clang ];
