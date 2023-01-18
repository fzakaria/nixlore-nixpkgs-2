From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libcddb: broaden platforms
Date: Wed, 18 Jan 2023 12:17:30 +0000
Message-ID: <211383.patch.220239e2340b@nixpkgs.nixlore.dev>
In-Reply-To: <211383@nixpkgs.nixlore.dev>
References: <211383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211383/commits/220239e2340b0c08c24c63387bfb6b9648507673
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine for FreeBSD and NetBSD, and the website explicitly calls
out Cygwin support.

(cherry picked from commit 32b654734274f3bf14328f1b7a035507c6311dab)
---
 pkgs/development/libraries/libcddb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libcddb/default.nix b/pkgs/development/libraries/libcddb/default.nix
index 5c41f9fb0bf7..79c11d75db1d 100644
--- a/pkgs/development/libraries/libcddb/default.nix
+++ b/pkgs/development/libraries/libcddb/default.nix
@@ -23,6 +23,6 @@ stdenv.mkDerivation rec {
     homepage = "http://libcddb.sourceforge.net/";
     license = licenses.lgpl2Plus;
     mainProgram = "cddb_query";
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = platforms.unix;
   };
 }
