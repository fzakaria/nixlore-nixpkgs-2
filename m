From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] octavePackages.octproj: unmark as broken
Date: Fri, 23 Dec 2022 02:00:08 +0000
Message-ID: <207359.patch.59742a5e0446@nixpkgs.nixlore.dev>
In-Reply-To: <207359@nixpkgs.nixlore.dev>
References: <207359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207359/commits/59742a5e0446a204c27ea9ab3458521674ea75f9
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package broke when Octave went to version 7.1.
nixpkgs commit 8399907be3c008b6e12863364d6f7848f52034b1 fixed this.

Octave's 7.2 release built the fix into Octave itself, so this is also
a non-issue now.
---
 pkgs/development/octave-modules/octproj/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/octave-modules/octproj/default.nix b/pkgs/development/octave-modules/octproj/default.nix
index 3769f7f675b5..bc0dd4ea2132 100644
--- a/pkgs/development/octave-modules/octproj/default.nix
+++ b/pkgs/development/octave-modules/octproj/default.nix
@@ -30,6 +30,5 @@ buildOctavePackage rec {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ KarlJoad ];
     description = "GNU Octave bindings to PROJ library for cartographic projections and CRS transformations";
-    broken = true; # error: unlink: operation failed: No such file or directory
   };
 }
