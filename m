From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] buildGo{Module,Package}: don't run vet linter
Date: Thu, 25 Aug 2022 11:53:11 +0000
Message-ID: <188284.patch.5b76f42372dd@nixpkgs.nixlore.dev>
In-Reply-To: <188284@nixpkgs.nixlore.dev>
References: <188284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188284/commits/5b76f42372dd0784d5661626c8ce23a7bea9ccfd
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/go/module.nix  | 1 +
 pkgs/build-support/go/package.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 8b5185979e45..84d9023209d3 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -212,6 +212,7 @@ let
         flags+=("-v" "-p" "$NIX_BUILD_CORES")
 
         if [ "$cmd" = "test" ]; then
+          flags+=(-vet=off)
           flags+=($checkFlags)
         fi
 
diff --git a/pkgs/build-support/go/package.nix b/pkgs/build-support/go/package.nix
index 56c8ceeca15f..957a65572b85 100644
--- a/pkgs/build-support/go/package.nix
+++ b/pkgs/build-support/go/package.nix
@@ -171,6 +171,7 @@ let
         flags+=("-v" "-p" "$NIX_BUILD_CORES")
 
         if [ "$cmd" = "test" ]; then
+          flags+=(-vet=off)
           flags+=($checkFlags)
         fi
 
