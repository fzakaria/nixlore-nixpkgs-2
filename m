From: "Derpford" <10187719+Derpford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Fix bad checksum
Date: Wed, 17 Jun 2020 21:36:30 +0000
Message-ID: <90690.patch.bb8f141f58b8@nixpkgs.nixlore.dev>
In-Reply-To: <90690@nixpkgs.nixlore.dev>
References: <90690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90690/commits/bb8f141f58b803b7fa37f2f7304fa1cc2dfeb67c
X-GitHub-Login: Derpford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old hash was done without `--unpack` option, resulting in a mismatch.
---
 pkgs/games/gzdoom/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/gzdoom/default.nix b/pkgs/games/gzdoom/default.nix
index db487263680a..a7197be0cb57 100644
--- a/pkgs/games/gzdoom/default.nix
+++ b/pkgs/games/gzdoom/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     owner = "coelckers";
     repo = "gzdoom";
     rev = "g${version}";
-    sha256 = "0x06069ywl3mndspyi4pq91myivpf3jkclwagbcvcd48zapfkvfh";
+    sha256 = "1xkkmbsdv64wyb9r2fv5mwyqw0bjryk528jghdrh47pndmjs9a38";
   };
 
   nativeBuildInputs = [ cmake makeWrapper ];
