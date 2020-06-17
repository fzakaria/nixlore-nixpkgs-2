From: "Derpford" <10187719+Derpford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Fetch submodules
Date: Wed, 17 Jun 2020 21:36:31 +0000
Message-ID: <90690.patch.ad11bf2af048@nixpkgs.nixlore.dev>
In-Reply-To: <90690@nixpkgs.nixlore.dev>
References: <90690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90690/commits/ad11bf2af048aacf1b1cf6d515c1b16b137c3d58
X-GitHub-Login: Derpford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the issue with `zmusic` not being brought in as a dependency.
---
 pkgs/games/gzdoom/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/gzdoom/default.nix b/pkgs/games/gzdoom/default.nix
index a7197be0cb57..97f9d007bcc6 100644
--- a/pkgs/games/gzdoom/default.nix
+++ b/pkgs/games/gzdoom/default.nix
@@ -11,6 +11,7 @@ stdenv.mkDerivation rec {
     repo = "gzdoom";
     rev = "g${version}";
     sha256 = "1xkkmbsdv64wyb9r2fv5mwyqw0bjryk528jghdrh47pndmjs9a38";
+    fetchSubmodules = true;
   };
 
   nativeBuildInputs = [ cmake makeWrapper ];
