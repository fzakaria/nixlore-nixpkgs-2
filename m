From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/73] cataclysm-dda: fix eval
Date: Tue, 10 Aug 2021 21:40:00 +0000
Message-ID: <133431.patch.82580b15188e@nixpkgs.nixlore.dev>
In-Reply-To: <133431@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431/commits/82580b15188e994aff429220d1634b3fc6ad357f
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea why this breaks now, but let's see if that's sufficient to make
ofborg happy.
---
 pkgs/games/cataclysm-dda/common.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/common.nix b/pkgs/games/cataclysm-dda/common.nix
index 33790cf88008..3a620c075deb 100644
--- a/pkgs/games/cataclysm-dda/common.nix
+++ b/pkgs/games/cataclysm-dda/common.nix
@@ -39,8 +39,6 @@ stdenv.mkDerivation {
 
   buildInputs = cursesDeps ++ optionals tiles tilesDeps;
 
-  enableParallelBuilding = true;
-
   postPatch = ''
     patchShebangs .
 
