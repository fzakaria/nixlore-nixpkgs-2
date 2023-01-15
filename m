From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seatd: broaden platforms
Date: Sun, 15 Jan 2023 21:31:51 +0000
Message-ID: <210990.patch.743ff3a0c741@nixpkgs.nixlore.dev>
In-Reply-To: <210990@nixpkgs.nixlore.dev>
References: <210990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210990/commits/743ff3a0c741d30d550554f47d4f424607f2d0ce
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the homepage:

> Currently supports Linux and FreeBSD, and has experimental NetBSD support.

(cherry picked from commit d3ca407d4398519236347ca2a421b857c8b140a2)
---
 pkgs/applications/misc/seatd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/seatd/default.nix b/pkgs/applications/misc/seatd/default.nix
index 22a1b9e74b78..8c10219903db 100644
--- a/pkgs/applications/misc/seatd/default.nix
+++ b/pkgs/applications/misc/seatd/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     changelog   = "https://git.sr.ht/~kennylevinsen/seatd/refs/${version}";
     homepage    = "https://sr.ht/~kennylevinsen/seatd/";
     license     = licenses.mit;
-    platforms   = platforms.linux;
+    platforms   = with platforms; freebsd ++ linux ++ netbsd;
     maintainers = with maintainers; [ emantor ];
   };
 }
