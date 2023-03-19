From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sgtpuzzles: use fetchGit rather than tarball-over-HTTP
Date: Sun, 19 Mar 2023 20:52:55 +0000
Message-ID: <222081.patch.16333fef796f@nixpkgs.nixlore.dev>
In-Reply-To: <222081@nixpkgs.nixlore.dev>
References: <222081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222081/commits/16333fef796f59852dddf43656cd789a4fba1c17
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation: Tarball-over-HTTP seemed flakey, and had an awkward
packaging flow. Let's just use git directly.
---
 pkgs/games/sgt-puzzles/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/sgt-puzzles/default.nix b/pkgs/games/sgt-puzzles/default.nix
index bf378cd188de..8b1e1d617c1c 100644
--- a/pkgs/games/sgt-puzzles/default.nix
+++ b/pkgs/games/sgt-puzzles/default.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "sgt-puzzles";
-  version = "20220913.27dd36e";
+  version = "20220913";
 
-  src = fetchurl {
-    url = "http://www.chiark.greenend.org.uk/~sgtatham/puzzles/puzzles-${version}.tar.gz";
-    hash = "sha256-fj1XWuXcW01uuC5dK2wDIrweyruSRdfEZBfmEj99zZE=";
+  src = fetchGit {
+    url = "https://git.tartarus.org/simon/puzzles.git";
+    rev = "27dd36e3e642d255702789423bb001b3ff08e8e3";
   };
 
   sgt-puzzles-menu = fetchurl {
