From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/78] dart.fetch-dart-deps: Don't allow overriding the deps derivation name
Date: Sun, 13 Nov 2022 13:26:17 +0000
Message-ID: <201027.patch.643b62c8f14c@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/643b62c8f14c8685c9be273991d9e568ba02b6bf
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dart/fetch-dart-deps/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/dart/fetch-dart-deps/default.nix b/pkgs/build-support/dart/fetch-dart-deps/default.nix
index c87714202776..fc4954ae9e83 100644
--- a/pkgs/build-support/dart/fetch-dart-deps/default.nix
+++ b/pkgs/build-support/dart/fetch-dart-deps/default.nix
@@ -148,7 +148,7 @@ let
       outputHashAlgo = "sha256";
       outputHashMode = "recursive";
       outputHash = if vendorHash != "" then vendorHash else lib.fakeSha256;
-    } // drvArgs);
+    } // (removeAttrs drvArgs [ "name" "pname" ]));
 in
 (makeSetupHook {
   # The setup hook should not be part of the fixed-output derivation.
