From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "tests.defaultPkgConfigPackages: Add recurseIntoAttrs"
Date: Mon, 30 Jan 2023 18:03:02 +0000
Message-ID: <213615.patch.deed04ab8120@nixpkgs.nixlore.dev>
In-Reply-To: <213615@nixpkgs.nixlore.dev>
References: <213615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213615/commits/deed04ab81207cf769af23d6f31b62afc2df0ec8
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f192e96d0771a9c8fa8e8c73e6ef66af56a548f8.
---
 pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix b/pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix
index 37687117987d..1e53a02ec8a9 100644
--- a/pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix
+++ b/pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix
@@ -42,4 +42,4 @@ let
     else testers.hasPkgConfigModule { inherit moduleName; package = pkg; };
 
 in
-  lib.recurseIntoAttrs allTests // { inherit tests-combined; }
+  allTests // { inherit tests-combined; }
