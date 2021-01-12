From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zeroad: add workaround for caching issue on ryzen
Date: Tue, 12 Jan 2021 20:37:38 +0000
Message-ID: <109177.patch.e679d9c9ad5a@nixpkgs.nixlore.dev>
In-Reply-To: <109177@nixpkgs.nixlore.dev>
References: <109177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109177/commits/e679d9c9ad5a87bc015e4fb5ded5ea82d32975fc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://trac.wildfiregames.com/ticket/4360

Fixes #100256
---
 pkgs/games/0ad/game.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
index 48302dae3d19..10a5c2ee8048 100644
--- a/pkgs/games/0ad/game.nix
+++ b/pkgs/games/0ad/game.nix
@@ -43,6 +43,12 @@ gcc9Stdenv.mkDerivation rec {
     })
   ];
 
+  postPatch = ''
+    # workaround caching issues on the ryzen platform, remove >= 0.0.24
+    # https://trac.wildfiregames.com/ticket/4360
+    sed -e 's|ENSURE|//ENSURE|g' -i source/lib/sysdep/arch/x86_x64/cache.cpp
+  '';
+
   configurePhase = ''
     # Delete shipped libraries which we don't need.
     rm -rf libraries/source/{enet,miniupnpc,nvtt,spidermonkey}
