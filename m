From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] nodejs: do not pass --without-snapshot
Date: Sun, 18 Jun 2023 07:59:29 +0000
Message-ID: <238377.patch.deb5cc6dc8a3@nixpkgs.nixlore.dev>
In-Reply-To: <238377@nixpkgs.nixlore.dev>
References: <238377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238377/commits/deb5cc6dc8a300ef9d64252445329f288869440e
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building --without-snapshot is no longer possible since v14. See
https://github.com/nodejs/node/commit/0822bfaa9f52aea289abd0e15a90b0df2e12f7e1
---
 pkgs/development/web/nodejs/nodejs.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index bd90641c16f2..e9872948e47c 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -70,7 +70,6 @@ let
     ] ++ (lib.optionals isCross [
       "--cross-compiling"
       "--without-intl"
-      "--without-snapshot"
       "--dest-cpu=${let platform = stdenv.hostPlatform; in
                     if      platform.isAarch32 then "arm"
                     else if platform.isAarch64 then "arm64"
