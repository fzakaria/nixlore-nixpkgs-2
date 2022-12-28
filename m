From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] coturn: override libevent openssl
Date: Wed, 28 Dec 2022 15:01:51 +0000
Message-ID: <208115.patch.79c12c64fb55@nixpkgs.nixlore.dev>
In-Reply-To: <208115@nixpkgs.nixlore.dev>
References: <208115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208115/commits/79c12c64fb5583084ab60cd1da8f122d8567ba2b
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libevent propagates openssl
coturn crashes when it has two different versions of openssl

(cherry picked from commit 6f6dbe2dcdc16467c64e9eae4d4344f396390119)
---
 pkgs/servers/coturn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/coturn/default.nix b/pkgs/servers/coturn/default.nix
index 92c1e9b4a30a..32e83a9c21c2 100644
--- a/pkgs/servers/coturn/default.nix
+++ b/pkgs/servers/coturn/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     openssl
-    libevent
+    (libevent.override { inherit openssl; })
     libprom
     libpromhttp
     libmicrohttpd
