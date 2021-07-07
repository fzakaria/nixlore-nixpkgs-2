From: "Mike Purvis" <mpurvis@clearpathrobotics.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Use rec instead of let.
Date: Wed, 07 Jul 2021 01:56:21 +0000
Message-ID: <129491.patch.44471cd70130@nixpkgs.nixlore.dev>
In-Reply-To: <129491@nixpkgs.nixlore.dev>
References: <129491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129491/commits/44471cd7013007c8003aff098e9d1de533ec2e78
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/flann/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/flann/default.nix b/pkgs/development/libraries/flann/default.nix
index c3fdb6ec6a93..283c815b199b 100644
--- a/pkgs/development/libraries/flann/default.nix
+++ b/pkgs/development/libraries/flann/default.nix
@@ -10,13 +10,10 @@
 , enablePython ? false
 }:
 
-let
+stdenv.mkDerivation rec {
   pname = "flann";
   version = "1.9.1";
 
-in stdenv.mkDerivation {
-  inherit pname version;
-
   src = fetchFromGitHub {
     owner = "flann-lib";
     repo = "flann";
