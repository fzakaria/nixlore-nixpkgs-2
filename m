From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oculante: (really) fix wayland
Date: Fri, 05 May 2023 04:47:16 +0000
Message-ID: <230034.patch.232b6e596860@nixpkgs.nixlore.dev>
In-Reply-To: <230034@nixpkgs.nixlore.dev>
References: <230034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230034/commits/232b6e5968600693b555a11125df2a1984a8f4af
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit cherry-picks a patch which is merged upstream but
unreleased.  The patch reverts obnoxious behavior in all previous
versions of oculante which would force X11 *even when $DISPLAY is
unset*.
---
 pkgs/applications/graphics/oculante/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/graphics/oculante/default.nix b/pkgs/applications/graphics/oculante/default.nix
index daf57b50f449..e6778bbf5523 100644
--- a/pkgs/applications/graphics/oculante/default.nix
+++ b/pkgs/applications/graphics/oculante/default.nix
@@ -17,6 +17,7 @@
 , gtk3
 , darwin
 , perl
+, fetchpatch
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -34,6 +35,17 @@ rustPlatform.buildRustPackage rec {
     lockFile = ./Cargo.lock;
   };
 
+  patches = [
+    # The commit below removes a hack that had been forcing X11,
+    # even if the user explicitly set `WINIT_UNIX_BACKEND=wayland`!
+    # The commit, which is merged upstream but unreleased, removes
+    # that hack.
+    (fetchpatch {
+      url = "https://github.com/woelper/oculante/commit/6ee60dec0bd430970b3dee9508b4cbaa325c5892.patch";
+      hash = "sha256-gvZ3ILsJqAA9x3f39sK7qltGbsu6/3XD8t8/QApJdRI=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
