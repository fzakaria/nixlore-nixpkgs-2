From: "Aleksandr Petrosyan" <a-p-petrosyan@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] [yandex-disk] Version bump to fix recently broken rpm
Date: Sat, 17 Jul 2021 12:09:57 +0000
Message-ID: <130450.patch.40aef079382f@nixpkgs.nixlore.dev>
In-Reply-To: <130450@nixpkgs.nixlore.dev>
References: <130450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130450/commits/40aef079382f9d08808f0b51d888a843e9651e2c
X-GitHub-Login: appetrosyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/yandex-disk/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/filesystems/yandex-disk/default.nix b/pkgs/tools/filesystems/yandex-disk/default.nix
index d2779e2b4c59..c4fea784844e 100644
--- a/pkgs/tools/filesystems/yandex-disk/default.nix
+++ b/pkgs/tools/filesystems/yandex-disk/default.nix
@@ -4,18 +4,18 @@ let
   p = if stdenv.is64bit then {
       arch = "x86_64";
       gcclib = "${stdenv.cc.cc.lib}/lib64";
-      sha256 = "14bpc5ddhxvgfxkxhj5q9z443s7z4nn1zf4k1hxj7rbf13rcpg00";
+      sha256 = "d61bf5c9bd285246f0e47fa529049e21cc187eb3";
     }
     else {
       arch = "i386";
       gcclib = "${stdenv.cc.cc.lib}/lib";
-      sha256 = "1s829q8gy9xgz0jm7w70aljqs2h49x402blqfr9zvn806aprmrm5";
+      sha256 = "929f530a7b31f95a7ae3e6a2a40c60f2f4f16fee";
     };
 in
 stdenv.mkDerivation rec {
 
   pname = "yandex-disk";
-  version = "0.1.5.1039";
+  version = "0.1.6.1074-1";
 
   src = fetchurl {
     url = "https://repo.yandex.ru/yandex-disk/rpm/stable/${p.arch}/${pname}-${version}-1.fedora.${p.arch}.rpm";
