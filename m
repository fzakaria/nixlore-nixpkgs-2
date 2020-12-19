From: "Christian Luetke Stetzkamp" <christian@lkamp.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3lock-color: reenable all platforms
Date: Sat, 19 Dec 2020 22:15:24 +0000
Message-ID: <107228.patch.c8c598e20c48@nixpkgs.nixlore.dev>
In-Reply-To: <107228@nixpkgs.nixlore.dev>
References: <107228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107228/commits/c8c598e20c48f214274015ce4fdf238fcc92efb8
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was restricted in 40b347f2051b158e4d077eb95eff02df8a65524f due to its
need for the SSE2 instruction set. However the upstream issue is now
resolved [1], so reenable support for all platforms.

[1] https://github.com/chrjguill/i3lock-color/issues/44
---
 pkgs/applications/window-managers/i3/lock-color.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/i3/lock-color.nix b/pkgs/applications/window-managers/i3/lock-color.nix
index a64e5ea33693..f07a1926f6e4 100644
--- a/pkgs/applications/window-managers/i3/lock-color.nix
+++ b/pkgs/applications/window-managers/i3/lock-color.nix
@@ -55,8 +55,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ malyn ];
     license = licenses.bsd3;
 
-    # Needs the SSE2 instruction set. See upstream issue
-    # https://github.com/chrjguill/i3lock-color/issues/44
-    platforms = platforms.x86;
+    platforms = platforms.all;
   };
 }
