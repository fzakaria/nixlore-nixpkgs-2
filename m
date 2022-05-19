From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] makeBinaryWrapper: remove cc from deps
Date: Thu, 19 May 2022 10:52:49 +0000
Message-ID: <173605.patch.8b79ef2cb6ac@nixpkgs.nixlore.dev>
In-Reply-To: <173605@nixpkgs.nixlore.dev>
References: <173605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173605/commits/8b79ef2cb6ac286ae3489bcc5a3e6bd546dac67f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/172249
---
 .../setup-hooks/make-binary-wrapper/default.nix              | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix b/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix
index f27a4c9fcdf2..a78d52fb42c7 100644
--- a/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix
+++ b/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , lib
+, darwin
 , makeSetupHook
 , dieHook
 , tests
@@ -8,7 +9,9 @@
 }:
 
 makeSetupHook {
-  deps = [ dieHook cc ];
+  deps = [ dieHook ]
+    # https://github.com/NixOS/nixpkgs/issues/148189
+    ++ lib.optional (stdenv.isDarwin && stdenv.isAarch64) darwin.cctools;
 
   substitutions = {
     cc = let
