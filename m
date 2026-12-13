From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] netpbm: add bashNonInteractive for the ppmquant shebang
Date: Sun, 13 Dec 2026 20:17:12 +0000
Message-ID: <601995.patch.5f3cf2fcad35@nixpkgs.nixlore.dev>
In-Reply-To: <601995@nixpkgs.nixlore.dev>
References: <601995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601995/commits/5f3cf2fcad358539ef966eb4f326a993c78981c8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netpbm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/netpbm/package.nix b/pkgs/by-name/ne/netpbm/package.nix
index 29fadb554a59..c05b6f4bc178 100644
--- a/pkgs/by-name/ne/netpbm/package.nix
+++ b/pkgs/by-name/ne/netpbm/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchsvn,
+  bashNonInteractive,
   pkg-config,
   libjpeg,
   libpng,
@@ -49,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     libtiff
     jbigkit
+    bashNonInteractive # Shebang of bin/ppmquant
   ]
   ++ lib.optional enableX11 libx11;
 
