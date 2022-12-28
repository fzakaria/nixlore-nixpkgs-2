From: "Smaug123" <patrick+github@patrickstevens.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Allow refs
Date: Wed, 28 Dec 2022 15:35:56 +0000
Message-ID: <208120.patch.d4b5a8a51a99@nixpkgs.nixlore.dev>
In-Reply-To: <208120@nixpkgs.nixlore.dev>
References: <208120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208120/commits/d4b5a8a51a99913fe322c4f554555355e51ceffa
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 9a7cd9aa9dee..7bd7c27242c7 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -487,6 +487,7 @@ rec {
           libiconv
           brotli.lib
           file
+          ncurses
         ] ++ lib.optional haveKRB5 libkrb5) ++
         (with pkgs."${finalLlvmPackages}"; [
           libcxx
@@ -494,7 +495,7 @@ rec {
           compiler-rt
           clang-unwrapped
         ]) ++
-        (with pkgs.darwin; [ dyld Libsystem CF ICU locale ] ++ lib.optional useAppleSDKLibs objc4);
+        (with pkgs.darwin; [ dyld libtapi cctools Libsystem CF ICU locale ] ++ lib.optional useAppleSDKLibs objc4);
 
       overrides = persistent;
     };
