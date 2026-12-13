From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] elfutils: add bashNonInteractive for the eu-make-debug-archive shebang
Date: Sun, 13 Dec 2026 20:23:20 +0000
Message-ID: <602000.patch.b74069a80916@nixpkgs.nixlore.dev>
In-Reply-To: <602000@nixpkgs.nixlore.dev>
References: <602000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602000/commits/b74069a80916c9fa4ecc9ea0143c8a8c12c29441
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elfutils/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/el/elfutils/package.nix b/pkgs/by-name/el/elfutils/package.nix
index 5dcad764a54c..7cc644ad2be4 100644
--- a/pkgs/by-name/el/elfutils/package.nix
+++ b/pkgs/by-name/el/elfutils/package.nix
@@ -10,6 +10,7 @@
   zlib,
   zstd,
   bzip2,
+  bashNonInteractive,
   bison,
   flex,
   gettext,
@@ -88,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
   buildInputs = [
+    bashNonInteractive # Shebang of bin/eu-make-debug-archive
     zlib
     zstd
     bzip2
