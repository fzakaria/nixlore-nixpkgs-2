From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beamPackages: Use nixpkgs fixed-point instead of rec
Date: Mon, 23 Aug 2021 14:12:39 +0000
Message-ID: <135450.patch.914705b89520@nixpkgs.nixlore.dev>
In-Reply-To: <135450@nixpkgs.nixlore.dev>
References: <135450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135450/commits/914705b89520b0dc43c316a8c527124d437075aa
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ensures that overlays are properly applied
---
 pkgs/top-level/beam-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index 334aac359b37..0e17410a21dc 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -1,10 +1,10 @@
-{ callPackage, wxGTK30, buildPackages, wxSupport ? true }:
+{ beam, callPackage, wxGTK30, buildPackages, wxSupport ? true }:
 
-rec {
+with beam; {
   lib = callPackage ../development/beam-modules/lib.nix { };
 
   # Each
-  interpreters = rec {
+  interpreters = with beam.interpreters; {
 
     # R24 is the default version.
     erlang = erlangR24; # The main switch to change default Erlang version.
