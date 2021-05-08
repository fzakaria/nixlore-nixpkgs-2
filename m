From: "birlorg" <python@birl.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] spipe: 1.5.0 -> 1.6.1
Date: Sat, 08 May 2021 20:26:22 +0000
Message-ID: <122237.patch.1a5f2a4e2590@nixpkgs.nixlore.dev>
In-Reply-To: <122237@nixpkgs.nixlore.dev>
References: <122237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122237/commits/1a5f2a4e259032c53f63c314dc1b0c4a8fd3ad83
X-GitHub-Login: birlorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix by re-adding '';
---
 pkgs/tools/networking/spiped/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/spiped/default.nix b/pkgs/tools/networking/spiped/default.nix
index 315d3b0c2470..8b9d4c9e7b89 100644
--- a/pkgs/tools/networking/spiped/default.nix
+++ b/pkgs/tools/networking/spiped/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     substituteInPlace libcperciva/POSIX/posix-l.sh       \
       --replace "rm" "${coreutils}/bin/rm"   \
       --replace "2>/dev/null" "2>stderr.log"
-
+   '';
 
   installPhase = ''
     runHook preInstall
