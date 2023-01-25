From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] argp-standalone: broaden platforms
Date: Wed, 25 Jan 2023 21:21:06 +0000
Message-ID: <212667.patch.bdc48ff116b0@nixpkgs.nixlore.dev>
In-Reply-To: <212667@nixpkgs.nixlore.dev>
References: <212667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212667/commits/bdc48ff116b060820fecd7e87841ed3eedeae348
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine for FreeBSD and NetBSD.
---
 pkgs/development/libraries/argp-standalone/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/argp-standalone/default.nix b/pkgs/development/libraries/argp-standalone/default.nix
index 2d6a36a8c467..f4fc2101e72b 100644
--- a/pkgs/development/libraries/argp-standalone/default.nix
+++ b/pkgs/development/libraries/argp-standalone/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://github.com/argp-standalone/argp-standalone";
     description = "Standalone version of arguments parsing functions from Glibc";
-    platforms = with platforms; darwin ++ linux;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ amar1729 ];
     license = licenses.lgpl21Plus;
   };
