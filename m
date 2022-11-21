From: "Olivier 'reivilibre" <olivier@librepush.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dar: include zstd as buildInput to support Zstd-compressed archives
Date: Mon, 21 Nov 2022 15:00:50 +0000
Message-ID: <202200.patch.b2eda78bea96@nixpkgs.nixlore.dev>
In-Reply-To: <202200@nixpkgs.nixlore.dev>
References: <202200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202200/commits/b2eda78bea963f18ed15b7fc0e263addb0e2c38c
X-GitHub-Login: reivilibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/dar/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/backup/dar/default.nix b/pkgs/tools/backup/dar/default.nix
index f17a805531c7..bb312656ed06 100644
--- a/pkgs/tools/backup/dar/default.nix
+++ b/pkgs/tools/backup/dar/default.nix
@@ -18,6 +18,7 @@ args @ {
   lzo,
   xz,
   zlib,
+  zstd,
   CoreFoundation,
 }:
 
@@ -53,6 +54,7 @@ stdenv.mkDerivation rec {
     lzo
     xz
     zlib
+    zstd
   ] ++ lib.optionals stdenv.isLinux [
     attr
     e2fsprogs
