From: "yangm2" <yangm2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] patch perl tests in Check phase
Date: Sat, 16 Jan 2021 03:58:26 +0000
Message-ID: <109493.patch.04a3a3361a62@nixpkgs.nixlore.dev>
In-Reply-To: <109493@nixpkgs.nixlore.dev>
References: <109493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109493/commits/04a3a3361a624136a9665795c8d70246c8975539
X-GitHub-Login: yangm2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/verilator/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/electronics/verilator/default.nix b/pkgs/applications/science/electronics/verilator/default.nix
index e16b4a20cc5c..cd3f65353b35 100644
--- a/pkgs/applications/science/electronics/verilator/default.nix
+++ b/pkgs/applications/science/electronics/verilator/default.nix
@@ -18,10 +18,11 @@ stdenv.mkDerivation rec {
   doCheck = true;
   checkTarget = "test";
 
-  postPatch = ''
+  preCheck = ''
     patchShebangs \
       src/flexfix \
-      src/vlcovgen
+      src/vlcovgen \
+      test_regress/t/*.pl
   '';
 
   meta = with lib; {
