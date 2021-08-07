From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-option: set platforms.all
Date: Sat, 07 Aug 2021 04:47:53 +0000
Message-ID: <132970.patch.8f18af2629da@nixpkgs.nixlore.dev>
In-Reply-To: <132970@nixpkgs.nixlore.dev>
References: <132970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132970/commits/8f18af2629da47715480479366e9e2d84df2d7f2
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

only built on linux currently but it is used on non-linux platforms e.g. darwin with home-manager
---
 pkgs/tools/nix/nixos-option/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/nix/nixos-option/default.nix b/pkgs/tools/nix/nixos-option/default.nix
index 216e2678e2e2..9137e5a716c5 100644
--- a/pkgs/tools/nix/nixos-option/default.nix
+++ b/pkgs/tools/nix/nixos-option/default.nix
@@ -8,5 +8,6 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     license = licenses.lgpl2Plus;
     maintainers = with maintainers; [ chkno ];
+    platforms = platforms.all;
   };
 }
