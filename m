From: "Archit Gupta" <accelbread@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nftables: Set meta.mainProgram to "nft"
Date: Sun, 06 Nov 2022 19:47:18 +0000
Message-ID: <199891.patch.58244a7189e3@nixpkgs.nixlore.dev>
In-Reply-To: <199891@nixpkgs.nixlore.dev>
References: <199891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199891/commits/58244a7189e3ecb1a0a3238ecce738587ea2b969
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nftables package only has one binary, and this enables running it through
`nix run nixpkgs#nftables`.
---
 pkgs/os-specific/linux/nftables/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
index 12c5b40ea4a5..abbb3d04a068 100644
--- a/pkgs/os-specific/linux/nftables/default.nix
+++ b/pkgs/os-specific/linux/nftables/default.nix
@@ -43,5 +43,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Only;
     platforms = platforms.linux;
     maintainers = with maintainers; [ izorkin ajs124 ];
+    mainProgram = "nft";
   };
 }
