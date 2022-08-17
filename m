From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coreboot: fix buildgcc patching
Date: Wed, 17 Aug 2022 06:48:13 +0000
Message-ID: <187068.patch.4688d3efc8a9@nixpkgs.nixlore.dev>
In-Reply-To: <187068@nixpkgs.nixlore.dev>
References: <187068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187068/commits/4688d3efc8a9368328ee6015b3430852e2f29a33
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have been a copy'n'paste mistake. `$out` doesn't exist
at this point.
---
 pkgs/development/tools/misc/coreboot-toolchain/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index 7e3604c3511a..3452ac6ef963 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -40,7 +40,7 @@ let
       dontInstall = true;
 
       postPatch = ''
-        patchShebangs $out/util/crossgcc/buildgcc
+        patchShebangs util/crossgcc/buildgcc
 
         mkdir -p util/crossgcc/tarballs
 
