From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tests.trivial-builders.references: specify as empty set instead of null on non-Linux
Date: Sun, 04 Dec 2022 11:40:29 +0000
Message-ID: <204462.patch.7950a226f658@nixpkgs.nixlore.dev>
In-Reply-To: <204462@nixpkgs.nixlore.dev>
References: <204462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204462/commits/7950a226f6580beddf86b4b1bca808e0dc053946
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please Nix CI (OfBorg) with empty set instead of null on non-linux platforms,
where NixOS tests are not supported.

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 pkgs/build-support/trivial-builders/test/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/test/default.nix b/pkgs/build-support/trivial-builders/test/default.nix
index 2b96426268e1..59dbba3f1841 100644
--- a/pkgs/build-support/trivial-builders/test/default.nix
+++ b/pkgs/build-support/trivial-builders/test/default.nix
@@ -24,7 +24,7 @@ recurseIntoAttrs {
   references =
     if stdenv.hostPlatform.isLinux
     then references
-    else null;
+    else {};
   writeCBin = callPackage ./writeCBin.nix {};
   writeShellApplication = callPackage ./writeShellApplication.nix {};
   writeScriptBin = callPackage ./writeScriptBin.nix {};
