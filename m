From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woodpecker-cli: patch out spurious CA certs errors
Date: Wed, 03 Aug 2022 08:24:38 +0000
Message-ID: <184968.patch.1413f5d17ba1@nixpkgs.nixlore.dev>
In-Reply-To: <184968@nixpkgs.nixlore.dev>
References: <184968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184968/commits/1413f5d17ba1c193ea1651b97079df8d94b8cf53
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #184875.
---
 .../tools/continuous-integration/woodpecker/cli.nix  | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/continuous-integration/woodpecker/cli.nix b/pkgs/development/tools/continuous-integration/woodpecker/cli.nix
index b5eda9efb917..aa83dfb16166 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/cli.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/cli.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, callPackage, fetchFromGitHub }:
+{ lib, buildGoModule, callPackage, fetchFromGitHub, fetchpatch }:
 let
   common = callPackage ./common.nix { };
 in
@@ -7,6 +7,16 @@ buildGoModule {
   inherit (common) version src ldflags postBuild;
   vendorSha256 = null;
 
+  patches = [
+    # Fixes https://github.com/NixOS/nixpkgs/issues/184875, until a new version
+    # is released.
+    (fetchpatch {
+      name = "display-system-ca-error-only-if-there-is-an-error.patch";
+      url = "https://github.com/woodpecker-ci/woodpecker/commit/1fb800329488de74c9db7cfc5dc43fb5a4efbad8.patch";
+      sha256 = "sha256-wKI/7PhbxsAD/qrl4nnkHyyQhQcvGlySysnxytGJzfU=";
+    })
+  ];
+
   subPackages = "cmd/cli";
 
   CGO_ENABLED = 0;
