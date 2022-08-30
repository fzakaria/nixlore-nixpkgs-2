From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coturn: enable sqlite support
Date: Tue, 30 Aug 2022 03:52:08 +0000
Message-ID: <188916.patch.4ae459c3ac13@nixpkgs.nixlore.dev>
In-Reply-To: <188916@nixpkgs.nixlore.dev>
References: <188916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188916/commits/4ae459c3ac138b3fdf1137bf7adb410e516afed2
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coturn uses SQL databases to store authentication credentials. Most users of coturn are going to expect sqlite support, since that's the default db

Without this being available during build, the default configure script disabled SQLite support, providing a coturn on NixOS that does not behave in the default manner.
---
 pkgs/servers/coturn/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/coturn/default.nix b/pkgs/servers/coturn/default.nix
index 695c881e9f66..bc347398115f 100644
--- a/pkgs/servers/coturn/default.nix
+++ b/pkgs/servers/coturn/default.nix
@@ -8,6 +8,7 @@
 , libprom
 , libpromhttp
 , libmicrohttpd
+, sqlite
 , nixosTests
 }:
 
@@ -29,6 +30,7 @@ stdenv.mkDerivation rec {
     libprom
     libpromhttp
     libmicrohttpd
+    sqlite.dev
   ];
 
   patches = [
