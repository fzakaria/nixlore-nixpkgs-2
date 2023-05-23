From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] hercules-ci-agent: replace help test with a better version test
Date: Tue, 23 May 2023 12:18:09 +0000
Message-ID: <233610.patch.3f17297fed52@nixpkgs.nixlore.dev>
In-Reply-To: <233610@nixpkgs.nixlore.dev>
References: <233610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233610/commits/3f17297fed522691d16096c9a6c5f3cc4c4acac4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b419a39f1f3283264ee63845cdcd526db10facae)
---
 .../hercules-ci-agent/default.nix                    | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix b/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix
index d655941e7a27..c5c52d29d3aa 100644
--- a/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix
+++ b/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix
@@ -9,8 +9,8 @@
   nixos,
   openssh,
   runc,
-  runCommand,
   stdenv,
+  testers,
 }:
 let
   inherit (haskell.lib.compose) overrideCabal addBuildTools justStaticExecutables;
@@ -34,13 +34,11 @@ in pkg.overrideAttrs (finalAttrs: o: {
       position = toString ./default.nix + ":1";
     };
     passthru = o.passthru // {
-
       tests = {
-        help = runCommand "test-hercules-ci-agent-help" { } ''
-          (${finalAttrs.finalPackage}/bin/hercules-ci-agent --help 2>&1 || true) | grep -F -- '--config'
-          (${lib.getExe finalAttrs.finalPackage} --help 2>&1 || true) | grep -F -- '--config'
-          touch $out
-        '';
+        version = testers.testVersion {
+          package = finalAttrs.finalPackage;
+          command = "hercules-ci-agent --help";
+        };
       } // lib.optionalAttrs (stdenv.isLinux) {
         # Does not test the package, but evaluation of the related NixOS module.
         nixos-simple-config = (nixos {
