From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goBuild{Module,Package}: don't run vet linter
Date: Fri, 19 Aug 2022 17:55:44 +0000
Message-ID: <187481.patch.7cf25cb746cd@nixpkgs.nixlore.dev>
In-Reply-To: <187481@nixpkgs.nixlore.dev>
References: <187481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187481/commits/7cf25cb746cd4abebd07bd672850d6037f9db8f7
X-GitHub-Login: SuperSandro2000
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
 
