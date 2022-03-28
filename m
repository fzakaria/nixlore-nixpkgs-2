From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nudoku: add reason and throwBool to fetchpatch
Date: Mon, 28 Mar 2022 22:46:39 +0000
Message-ID: <166151.patch.ba13d4483c59@nixpkgs.nixlore.dev>
In-Reply-To: <166151@nixpkgs.nixlore.dev>
References: <166151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166151/commits/ba13d4483c59508380d4e413b520c5bf7c72d41f
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/nudoku/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/nudoku/default.nix b/pkgs/games/nudoku/default.nix
index d3e3d039d986..0c64baee76d0 100644
--- a/pkgs/games/nudoku/default.nix
+++ b/pkgs/games/nudoku/default.nix
@@ -12,11 +12,12 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-    # Pull upstream fix for ncurses-6.3
     (fetchpatch {
       name = "ncurses-6.3.patch";
       url = "https://github.com/jubalh/nudoku/commit/93899a0fd72e04b9f257e5f54af53466106b5959.patch";
       sha256 = "1h3za0dnx8fk3vshql5mhcici8aw8j0vr7ra81p3r1rii4c479lm";
+      reason = "${pname}: upstream fix for ncurses-6.3";
+      throwBool = lib.versionAtLeast version "2.1.1";
     })
   ];
 
@@ -38,4 +39,3 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ dtzWill ];
   };
 }
-
