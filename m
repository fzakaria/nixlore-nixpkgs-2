From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert part of "Merge #140069: transmission: fixes ..."
Date: Sat, 02 Oct 2021 06:59:48 +0000
Message-ID: <140243.patch.c3e1395498a4@nixpkgs.nixlore.dev>
In-Reply-To: <140243@nixpkgs.nixlore.dev>
References: <140243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140243/commits/c3e1395498a4c4740a32796c94a5621c3bfba156
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ff12d5283210f1879053725cfba37f892db40e55, reversing
changes made to 92609f3d9bc3acffbdbe54fa1c591a885612aa73 (partially).
---
 pkgs/applications/networking/p2p/transmission/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
index ba62b15b052d..72fb773477f7 100644
--- a/pkgs/applications/networking/p2p/transmission/default.nix
+++ b/pkgs/applications/networking/p2p/transmission/default.nix
@@ -87,7 +87,7 @@ in stdenv.mkDerivation {
       include <abstractions/nameservice>
       include <abstractions/ssl_certs>
       include "${apparmorRulesFromClosure { name = "transmission-daemon"; } ([
-        curl libevent openssl pcre zlib libnatpmp miniupnpc
+        curl libevent openssl pcre zlib
       ] ++ lib.optionals enableSystemd [ systemd ]
         ++ lib.optionals stdenv.isLinux [ inotify-tools ]
       )}"
