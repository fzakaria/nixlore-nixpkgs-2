From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] freeradius: remove useless null asserts
Date: Mon, 09 May 2022 21:37:36 +0000
Message-ID: <172250.patch.b86571f4f550@nixpkgs.nixlore.dev>
In-Reply-To: <172250@nixpkgs.nixlore.dev>
References: <172250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172250/commits/b86571f4f550418641efb2cf374595cc96e81b3c
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/freeradius/default.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/servers/freeradius/default.nix b/pkgs/servers/freeradius/default.nix
index 3999d422d21d..faaa472e9649 100644
--- a/pkgs/servers/freeradius/default.nix
+++ b/pkgs/servers/freeradius/default.nix
@@ -20,16 +20,7 @@
 , withYubikey ? false, libyubikey
 }:
 
-assert withSqlite -> sqlite != null;
-assert withLdap -> openldap != null;
-assert withPcap -> libpcap != null;
-assert withCap -> libcap != null;
-assert withMemcached -> libmemcached != null;
-assert withRedis -> hiredis != null;
-assert withMysql -> libmysqlclient != null;
-assert withYubikey -> libyubikey != null;
-assert withCollectd -> collectd != null;
-assert withRest -> curl != null && withJson;
+assert withRest -> withJson;
 
 stdenv.mkDerivation rec {
   pname = "freeradius";
