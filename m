From: "Ethin Probst" <harlydavidsen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blightmud: 3.5.0 -> 4.0.0
Date: Fri, 16 Sep 2022 11:30:54 +0000
Message-ID: <191482.patch.38b688f59b06@nixpkgs.nixlore.dev>
In-Reply-To: <191482@nixpkgs.nixlore.dev>
References: <191482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191482/commits/38b688f59b06a618da1011725d51693f3aeff8f5
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/blightmud/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/blightmud/default.nix b/pkgs/games/blightmud/default.nix
index 43feb8b7c2a8..677b73ebdf41 100644
--- a/pkgs/games/blightmud/default.nix
+++ b/pkgs/games/blightmud/default.nix
@@ -3,16 +3,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "blightmud";
-  version = "3.5.0";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-DaICzwBew90YstV42wiY0IbvR1W4Hm8dzo3xY2qlMGQ=";
+    hash = "sha256-80uTwbZjXoQnfP0VWM/CnvaHyRsPA1puASJwBm3GqJk=";
   };
 
-  cargoSha256 = "sha256-BamMTPh+GN9GG4puxyTauPhjCC8heCu1wsgFaw98s9U=";
+  cargoSha256 = "sha256-uXr/5G0TH3EKqPwUKTwOguBExBEYB1D3/hr8nzOwCcM=";
 
   buildFeatures = lib.optional withTTS "tts";
 
@@ -56,6 +56,7 @@ rustPlatform.buildRustPackage rec {
       "test_lua_script"
       "timer_test"
       "validate_assertion_fail"
+      "test_is_connected"
     ];
     skipFlag = test: "--skip " + test;
   in builtins.concatStringsSep " " (builtins.map skipFlag skipList);
