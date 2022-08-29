From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tests.coq.overrideCoqDerivation: use runCommand instead of runCommandNoCC
Date: Mon, 29 Aug 2022 06:02:53 +0000
Message-ID: <188766.patch.49e6d1b81329@nixpkgs.nixlore.dev>
In-Reply-To: <188766@nixpkgs.nixlore.dev>
References: <188766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188766/commits/49e6d1b81329a7847114dfa377f17d144a416acc
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/coq/overrideCoqDerivation/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/test/coq/overrideCoqDerivation/default.nix b/pkgs/test/coq/overrideCoqDerivation/default.nix
index 9fef57765400..c251c498e609 100644
--- a/pkgs/test/coq/overrideCoqDerivation/default.nix
+++ b/pkgs/test/coq/overrideCoqDerivation/default.nix
@@ -1,4 +1,4 @@
-{ lib, coq, mkCoqPackages, runCommandNoCC }:
+{ lib, coq, mkCoqPackages, runCommand }:
 
 let
 
@@ -24,7 +24,7 @@ let
       coqPackages.QuickChick;
 in
 
-runCommandNoCC
+runCommand
   "coq-overrideCoqDerivation-test-0.1"
   { meta.maintainers = with lib.maintainers; [cdepillabout]; }
   ''
