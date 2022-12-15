From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coturn: override libevent openssl
Date: Thu, 15 Dec 2022 14:23:31 +0000
Message-ID: <206255.patch.6f6dbe2dcdc1@nixpkgs.nixlore.dev>
In-Reply-To: <206255@nixpkgs.nixlore.dev>
References: <206255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206255/commits/6f6dbe2dcdc16467c64e9eae4d4344f396390119
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libevent propagates openssl
coturn crashes when it has two different versions of openssl
---
 pkgs/servers/coturn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/coturn/default.nix b/pkgs/servers/coturn/default.nix
index 6b9bee6dcdae..466da7c6c13d 100644
--- a/pkgs/servers/coturn/default.nix
+++ b/pkgs/servers/coturn/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     openssl
-    libevent
+    (libevent.override { inherit openssl; })
     libprom
     libpromhttp
     libmicrohttpd
