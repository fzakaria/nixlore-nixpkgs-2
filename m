From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/31] mkDerivation: Add __cleanAttrs ? false
Date: Sun, 19 Feb 2023 23:30:55 +0000
Message-ID: <217243.patch.59db5a55570a@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/59db5a55570a16ab678a0b81766470043c5f5789
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes unnecessary implementation details from the package
attrset.
---
 pkgs/applications/misc/hello/default.nix | 2 ++
 pkgs/stdenv/generic/make-derivation.nix  | 4 +++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
index e9b9e4f4b96e..37f718d71cae 100644
--- a/pkgs/applications/misc/hello/default.nix
+++ b/pkgs/applications/misc/hello/default.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  __cleanAttrs = true;
+
   passthru.tests = {
     version = testers.testVersion { package = hello; };
 
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 81803f2052e6..6bdff2e8e6bc 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -288,6 +288,7 @@ else let
        "nativeCheckInputs" "nativeInstallCheckInputs"
        "__darwinAllowLocalNetworking"
        "__impureHostDeps" "__propagatedImpureHostDeps"
+       "__cleanAttrs"
        "sandboxProfile" "propagatedSandboxProfile"]
        ++ lib.optional (__structuredAttrs || envIsExportable) "env"))
     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
@@ -591,12 +592,13 @@ lib.extendDerivation
       outputs = drvAttrs.outputs or ["out"];
       outputName = lib.head outputs;
     in
-      drvAttrs
+      lib.optionalAttrs (! attrs.__cleanAttrs or false) drvAttrs
       // lib.genAttrs outputs (o: strict.${o})
       // {
         type = "derivation";
         inherit drvAttrs outputName;
         inherit (strict) drvPath;
+        inherit (drvAttrs) name;
         outPath = strict.${outputName};
       }
   );
