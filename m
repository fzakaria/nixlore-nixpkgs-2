From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add teos package (The Eye of Satoshi) with clightning watchtower plugin
Date: Fri, 14 Oct 2022 14:53:17 +0000
Message-ID: <195782.c1279116258@nixpkgs.nixlore.dev>
In-Reply-To: <195782@nixpkgs.nixlore.dev>
References: <195782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195782#issuecomment-1279116258
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried this on aarch64-darwin and got lucky. My compilation output contained more info:
```
  cargo:warning=curl/lib/hostip.c:72:10: fatal error: 'SystemConfiguration/SCDynamicStoreCopySpecific.h' file not found
  cargo:warning=#include <SystemConfiguration/SCDynamicStoreCopySpecific.h>
  cargo:warning=         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  cargo:warning=1 error generated.
  exit status: 1
```
leading to the following fix:
``` patch
diff --git a/pkgs/applications/blockchains/teos/default.nix b/pkgs/applications/blockchains/teos/default.nix
index c92b2ebfa34..0fbb968a66e 100644
--- a/pkgs/applications/blockchains/teos/default.nix
+++ b/pkgs/applications/blockchains/teos/default.nix
@@ -8,6 +8,7 @@
 , protobuf
 , rustfmt
 , Security
+, SystemConfiguration
 }:
 
 let
@@ -31,7 +32,7 @@ let
 
   buildInputs = [
     openssl
-  ] ++ lib.optionals stdenv.isDarwin [ Security ];
+  ] ++ lib.optionals stdenv.isDarwin [ Security SystemConfiguration ];
 
   nativeBuildInputs = [
     perl  # used by openssl-sys to configure
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ffbf0271ac6..e0edf27318e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33234,7 +33234,7 @@ with pkgs;
   taro = callPackage ../applications/blockchains/taro { };
 
   inherit (callPackages ../applications/blockchains/teos {
-    inherit (darwin.apple_sdk.frameworks) Security;
+    inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
   })
     teos
     teos-watchtower-plugin;
```
So the build now works fine, however, the tests fail with:
```
...
test retrier::tests::test_manage_retry_unreachable ... FAILED
...
---- retrier::tests::test_manage_retry_unreachable stdout ----
thread 'retrier::tests::test_manage_retry_unreachable' panicked at 'assertion failed:
wt_client.lock().unwrap().towers.get(&tower_id).unwrap().status.is_unreachable()', watchtower-plugin/src/retrier.rs:518:9
```
Is there a way how to skip a single test in buildRustPackage?

If not, let's just skip the tests for aarch64-darwin with `doCheck = !(stdenv.isDarwin && stdenv.isAarch64);` (tests on x86_64-darwin pass)

In both cases of skipping the test, let's add the error output above as a comment to indicate why we skipped the tests.
