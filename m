From: "Jamie McClymont" <jamie@kwiius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] bcachefs-tools: enable parallel building
Date: Wed, 09 Mar 2022 11:27:41 +0000
Message-ID: <163433.patch.5a8602a87bbb@nixpkgs.nixlore.dev>
In-Reply-To: <163433@nixpkgs.nixlore.dev>
References: <163433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163433/commits/5a8602a87bbbd48a6e05083d07afda56a80d90dc
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
