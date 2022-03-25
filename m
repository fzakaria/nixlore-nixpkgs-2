From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions: add cachix, hci to passthru.tests
Date: Fri, 25 Mar 2022 14:52:13 +0000
Message-ID: <163572.c1079103724@nixpkgs.nixlore.dev>
In-Reply-To: <163572@nixpkgs.nixlore.dev>
References: <163572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163572#issuecomment-1079103724
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The simplest solution I could think of was this:

```diff
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 4510948b436..95bc249dbd3 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -10,6 +10,8 @@
 , storeDir ? "/nix/store"
 , stateDir ? "/nix/var"
 , confDir ? "/etc"
+
+, haskellPackages
 }:
 let
   boehmgc-nix_2_3 = boehmgc.override { enableLargeConfig = true; };
@@ -29,14 +31,35 @@ let
     requiredSystemFeatures = null;
   });
 
-  common = args:
-    callPackage
-      (import ./common.nix ({ inherit lib fetchFromGitHub; } // args))
-      {
-        inherit Security storeDir stateDir confDir;
-        boehmgc = boehmgc-nix;
-        aws-sdk-cpp = aws-sdk-cpp-nix;
+  addHaskellTests = nixDrv:
+    let
+      applicableHaskellConsumers = lib.filterAttrs (
+        _: hdrv: builtins.any (drv: drv.out or null == nixDrv.out) hdrv.buildInputs
+      ) {
+        inherit (haskellPackages)
+          cachix
+          hercules-ci-agent
+          hercules-ci-cnix-expr
+          hercules-ci-cnix-store
+          ;
+      };
+    in
+    nixDrv.overrideAttrs (old: {
+      passthru = old.passthru or { } // {
+        tests = old.tests or { } // applicableHaskellConsumers;
       };
+    });
+
+  common = args:
+    addHaskellTests (
+      callPackage
+        (import ./common.nix ({ inherit lib fetchFromGitHub; } // args))
+        {
+          inherit Security storeDir stateDir confDir;
+          boehmgc = boehmgc-nix;
+          aws-sdk-cpp = aws-sdk-cpp-nix;
+        }
+    );
 in lib.makeExtensible (self: {
   nix_2_3 = (common rec {
     version = "2.3.16";
```
