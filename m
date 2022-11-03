From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpytop: No longer broken on Darwin
Date: Thu, 03 Nov 2022 13:44:18 +0000
Message-ID: <199346.patch.edb6a65fc905@nixpkgs.nixlore.dev>
In-Reply-To: <199346@nixpkgs.nixlore.dev>
References: <199346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199346/commits/edb6a65fc905845a24bc1a3c0efd399951d57c58
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bpytop` was last reported broken on Darwin in version `1.0.0`. It is no longer broken.
---
 pkgs/tools/system/bpytop/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/tools/system/bpytop/default.nix b/pkgs/tools/system/bpytop/default.nix
index f0df9fa2e314..6bc0e4527a85 100644
--- a/pkgs/tools/system/bpytop/default.nix
+++ b/pkgs/tools/system/bpytop/default.nix
@@ -45,8 +45,5 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ aw ];
     platforms = with platforms; linux ++ freebsd ++ darwin;
-
-    # https://github.com/NixOS/nixpkgs/pull/94625#issuecomment-668509399
-    broken = stdenv.isDarwin && stdenv.isx86_64;
   };
 }
