From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Apply suggestions from code review
Date: Thu, 25 Aug 2022 09:03:37 +0000
Message-ID: <188274.patch.f91bf752854c@nixpkgs.nixlore.dev>
In-Reply-To: <188274@nixpkgs.nixlore.dev>
References: <188274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188274/commits/f91bf752854c2aa6acf6702a30984798859005b3
X-GitHub-Login: firefly-cpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/machine-learning/uarmsolver/default.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/machine-learning/uarmsolver/default.nix b/pkgs/applications/science/machine-learning/uarmsolver/default.nix
index 103dba08b3fd..b04d4a010783 100644
--- a/pkgs/applications/science/machine-learning/uarmsolver/default.nix
+++ b/pkgs/applications/science/machine-learning/uarmsolver/default.nix
@@ -1,10 +1,10 @@
 { lib
-, gccStdenv
+, stdenv
 , fetchFromGitHub
 , cmake
 }:
 
-gccStdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "uarmsolver";
   version = "0.2.4";
 
@@ -25,7 +25,7 @@ gccStdenv.mkDerivation rec {
     description = "universal Association Rule Mining Solver";
     homepage    = "https://github.com/firefly-cpp/uARMSolver";
     license     = licenses.mit;
-    platforms   = platforms.all;
+    platforms   = platforms.linux;
     maintainers = with maintainers; [ firefly-cpp ];
   };
 }
