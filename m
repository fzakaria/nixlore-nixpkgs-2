From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTests: Add hvf to requiredSystemFeatures on darwin
Date: Wed, 28 Sep 2022 13:47:25 +0000
Message-ID: <193336.patch.e39a5efc4504@nixpkgs.nixlore.dev>
In-Reply-To: <193336@nixpkgs.nixlore.dev>
References: <193336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193336/commits/e39a5efc4504099194032dfabdf60a0c4c78f181
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/run.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
index 0cd07d8afd21..c0dd8c0735c4 100644
--- a/nixos/lib/testing/run.nix
+++ b/nixos/lib/testing/run.nix
@@ -1,6 +1,13 @@
 { config, hostPkgs, lib, ... }:
 let
   inherit (lib) types mkOption mdDoc;
+
+  vmHostPlatform = hostPkgs.stdenv.buildPlatform;
+
+  virtualisationFeature =
+    if vmHostPlatform.isLinux then [ "kvm" ]
+    else if vmHostPlatform.isDarwin then [ "hvf" ]
+    else throw "Don't know how to require virtualisation on platform ${vmHostPlatform.system}";
 in
 {
   options = {
@@ -33,7 +40,7 @@ in
       derivation = hostPkgs.stdenv.mkDerivation {
         name = "vm-test-run-${config.name}";
 
-        requiredSystemFeatures = [ "kvm" "nixos-test" ];
+        requiredSystemFeatures = virtualisationFeature ++ [ "nixos-test" ];
 
         buildCommand = ''
           mkdir -p $out
