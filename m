From: "Thomas Watson" <twatson52@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grub: avoid unreliable parallel building
Date: Sat, 12 Aug 2023 17:43:25 +0000
Message-ID: <248747.patch.710253085cb9@nixpkgs.nixlore.dev>
In-Reply-To: <248747@nixpkgs.nixlore.dev>
References: <248747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248747/commits/710253085cb9540ad5a4cfc7c06baff14b4e6580
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, messages similar to the following sometimes appear and the
build fails:
    end-of-file within string
    msgfilter: found 1 fatal error
---
 pkgs/tools/misc/grub/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
index 27702a6ba4a8..ac404da4a8b3 100644
--- a/pkgs/tools/misc/grub/default.nix
+++ b/pkgs/tools/misc/grub/default.nix
@@ -172,7 +172,7 @@ stdenv.mkDerivation rec {
                else lib.optionalString inPCSystems "${pcSystems.${stdenv.hostPlatform.system}.target}-pc";
 
   doCheck = false;
-  enableParallelBuilding = true;
+  enableParallelBuilding = false; # unreliable due to msgfilter races
 
   postInstall = ''
     # Avoid a runtime reference to gcc
