From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/37] shared-mime-info: fix static build
Date: Sun, 29 Aug 2021 17:59:40 +0000
Message-ID: <136107.patch.009b6ba66e3f@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/009b6ba66e3f65e2f12fd12226760ab080e97423
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/static.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 0dc90ad3f24f..c902f87dd22c 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -77,7 +77,7 @@ self: super: let
       });
     };
 
-in {
+in rec {
   stdenv = foldl (flip id) super.stdenv staticAdapters;
 
   boost = super.boost.override {
@@ -130,6 +130,11 @@ in {
     stdenv = super.stdenv;
   };
 
+  shared-mime-info = super.shared-mime-info.overrideAttrs (old: {
+    NIX_MESON_DEPENDENCY_STATIC = true;
+    buildInputs = (old.buildInputs or []) ++ [ zlib ];
+  });
+
   zlib = super.zlib.override {
     # Don’t use new stdenv zlib because
     # it doesn’t like the --disable-shared flag
