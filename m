From: "Isaac Shapira" <fresheyeball@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fuckery deployed
Date: Fri, 13 Aug 2021 03:04:16 +0000
Message-ID: <133698.patch.b6e553eabad3@nixpkgs.nixlore.dev>
In-Reply-To: <133698@nixpkgs.nixlore.dev>
References: <133698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133698/commits/b6e553eabad335c6cf1de54b8ef95b753345a61a
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/github-runner.nix     | 8 +-------
 .../continuous-integration/github-runner/default.nix      | 8 +++++---
 2 files changed, 6 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
index 9627b723f8f1..ee18976f51ee 100644
--- a/nixos/modules/services/continuous-integration/github-runner.nix
+++ b/nixos/modules/services/continuous-integration/github-runner.nix
@@ -120,13 +120,7 @@ in
         RUNNER_ROOT = runtimeDir;
       };
 
-      path = (with pkgs; [
-        bash
-        coreutils
-        git
-        gnutar
-        gzip
-      ]) ++ [
+      path = [
         config.nix.package
       ] ++ cfg.extraPackages;
 
diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
index e2d40630905c..17958b23fe2f 100644
--- a/pkgs/development/tools/continuous-integration/github-runner/default.nix
+++ b/pkgs/development/tools/continuous-integration/github-runner/default.nix
@@ -20,7 +20,7 @@
 }:
 let
   pname = "github-actions-runner";
-  version = "2.279.0";
+  version = "2.280.1";
 
   deps = (import ./deps.nix { inherit fetchurl; });
   nugetPackages = map
@@ -84,8 +84,10 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "actions";
     repo = "runner";
-    rev = "6b75179ec79e2041b3b5b4e9206b73db2d206aac"; # v${version}
-    sha256 = "sha256-d7LAHL8Ff7R++d1HuLxWjtiBZRogySe7xHY/xJAcFms=";
+    # v${version} would be better but causes nuget to barf,
+    # so hash version of the tag instead.
+    rev = "4d17f77f5e8d552740a91ce2868fd05ff5a0dfee";
+    sha256 = "sha256:0ag18a8m6ymk0r2g1fn37332jsm3dw9qykc52k2qd6ykzhpigjvb";
   };
 
   nativeBuildInputs = [
