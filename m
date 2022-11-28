From: "David Zmick" <david@dpzmick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mark gdb as unsupported on aarch64-darwin
Date: Mon, 28 Nov 2022 00:05:04 +0000
Message-ID: <203373.patch.ad651f02dd28@nixpkgs.nixlore.dev>
In-Reply-To: <203373@nixpkgs.nixlore.dev>
References: <203373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203373/commits/ad651f02dd28c56248fdd1fa837c75a04d63113b
X-GitHub-Login: dpzmick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of Nov 2022, gdb does not support aarch64-darwin
---
 pkgs/development/tools/misc/gdb/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
index 4486636a9f50..7320fe1929e3 100644
--- a/pkgs/development/tools/misc/gdb/default.nix
+++ b/pkgs/development/tools/misc/gdb/default.nix
@@ -141,7 +141,8 @@ stdenv.mkDerivation rec {
 
     license = lib.licenses.gpl3Plus;
 
-    platforms = with platforms; linux ++ cygwin ++ darwin;
+    # GDB upstream does not support ARM darwin
+    platforms = with platforms; linux ++ cygwin ++ ["x86_64-darwin"];
     maintainers = with maintainers; [ pierron globin lsix ];
   };
 }
