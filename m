From: "Jamie McClymont" <jamie@kwiius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] bcachefs-tools: enable parallel building
Date: Fri, 25 Mar 2022 21:22:51 +0000
Message-ID: <165790.patch.d606a05402ab@nixpkgs.nixlore.dev>
In-Reply-To: <165790@nixpkgs.nixlore.dev>
References: <165790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165790/commits/d606a05402ab8ada6b5e7fbff926d97d1eb6d7ad
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5a8602a87bbbd48a6e05083d07afda56a80d90dc)
---
 pkgs/tools/filesystems/bcachefs-tools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
index 1a9cf9de04cf..c1d26202877a 100644
--- a/pkgs/tools/filesystems/bcachefs-tools/default.nix
+++ b/pkgs/tools/filesystems/bcachefs-tools/default.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation {
     smoke-test = nixosTests.bcachefs;
   };
 
+  enableParallelBuilding = true;
+
   meta = with lib; {
     description = "Tool for managing bcachefs filesystems";
     homepage = "https://bcachefs.org/";
