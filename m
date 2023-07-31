From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "lib/tests: Add cacert"
Date: Mon, 31 Jul 2023 21:00:38 +0000
Message-ID: <246438.patch.e0a2e64245c0@nixpkgs.nixlore.dev>
In-Reply-To: <246438@nixpkgs.nixlore.dev>
References: <246438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246438/commits/e0a2e64245c0d64a2298a6d07ef851aca682749a
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 63f53c951fbc7110b6d6e918a649a54531f03d4c.
---
 lib/path/tests/default.nix | 1 -
 lib/tests/release.nix      | 1 -
 2 files changed, 2 deletions(-)

diff --git a/lib/path/tests/default.nix b/lib/path/tests/default.nix
index f137c8e3248f..50d40cdfa476 100644
--- a/lib/path/tests/default.nix
+++ b/lib/path/tests/default.nix
@@ -15,7 +15,6 @@ pkgs.runCommand "lib-path-tests" {
     nix
     jq
     bc
-    pkgs.cacert
   ];
 } ''
   # Needed to make Nix evaluation work
diff --git a/lib/tests/release.nix b/lib/tests/release.nix
index 460c7a7dc8fe..531986025083 100644
--- a/lib/tests/release.nix
+++ b/lib/tests/release.nix
@@ -23,7 +23,6 @@ let
         })
       ];
       nativeBuildInputs = [
-        pkgs.cacert
         nix
       ];
       strictDeps = true;
