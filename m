From: "Smaug123" <patrick+github@patrickstevens.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Allow in next stage
Date: Wed, 28 Dec 2022 15:35:57 +0000
Message-ID: <208120.patch.1ff65c29cfb9@nixpkgs.nixlore.dev>
In-Reply-To: <208120@nixpkgs.nixlore.dev>
References: <208120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208120/commits/1ff65c29cfb9ccbd48dbb8d871c6a30bf78cfca3
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 7bd7c27242c7..979248e5a432 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -564,6 +564,7 @@ rec {
           libiconv
           brotli.lib
           file
+          ncurses
         ] ++ lib.optional haveKRB5 libkrb5) ++
         (with pkgs."${finalLlvmPackages}"; [
           libcxx
@@ -573,7 +574,7 @@ rec {
           compiler-rt
           clang-unwrapped
         ]) ++
-        (with pkgs.darwin; [ dyld ICU Libsystem locale ] ++ lib.optional useAppleSDKLibs objc4);
+        (with pkgs.darwin; [ dyld libtapi cctools ICU Libsystem locale ] ++ lib.optional useAppleSDKLibs objc4);
 
       overrides = persistent;
     };
@@ -746,6 +747,7 @@ rec {
         cc.expand-response-params
         libxml2.out
         file
+        ncurses
       ] ++ lib.optional haveKRB5 libkrb5
       ++ lib.optionals localSystem.isAarch64 [
         pkgs.updateAutotoolsGnuConfigScriptsHook
