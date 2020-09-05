From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "texinfo: patch cross-build in non-interactive build mode"
Date: Sat, 05 Sep 2020 12:18:39 +0000
Message-ID: <97218.patch.36cf2373a012@nixpkgs.nixlore.dev>
In-Reply-To: <97218@nixpkgs.nixlore.dev>
References: <97218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97218/commits/36cf2373a012691aa72108e3e361049dd908530b
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Non-interactive mode is needed for bootstrapping of darwin stdenv.

This reverts commit 765d3e12bc8167dd97dc266c36d809145bfa7584.
---
 pkgs/development/tools/misc/texinfo/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
index f0f4c269fae7..b96bebf37ee3 100644
--- a/pkgs/development/tools/misc/texinfo/common.nix
+++ b/pkgs/development/tools/misc/texinfo/common.nix
@@ -12,7 +12,7 @@
 # files.
 
 let
-  crossBuildTools = stdenv.hostPlatform != stdenv.buildPlatform;
+  crossBuildTools = interactive && stdenv.hostPlatform != stdenv.buildPlatform;
 in
 
 with stdenv.lib;
