From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "Revert "tests.defaultPkgConfigPackages: Add recurseIntoAttrs""
Date: Tue, 31 Jan 2023 14:14:03 +0000
Message-ID: <213784.patch.9520feaf765d@nixpkgs.nixlore.dev>
In-Reply-To: <213784@nixpkgs.nixlore.dev>
References: <213784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213784/commits/9520feaf765d232d7455b93c83e077edfd38f7af
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit deed04ab81207cf769af23d6f31b62afc2df0ec8.
---
 pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix b/pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix
index 1e53a02ec8a9..37687117987d 100644
--- a/pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix
+++ b/pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix
@@ -42,4 +42,4 @@ let
     else testers.hasPkgConfigModule { inherit moduleName; package = pkg; };
 
 in
-  allTests // { inherit tests-combined; }
+  lib.recurseIntoAttrs allTests // { inherit tests-combined; }
