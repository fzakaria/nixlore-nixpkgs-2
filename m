From: "Semion Nadezhdin" <me@sg-studio.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] cc-wrapper: broaden explicit libc++abi linking for LLVM stdenv
Date: Fri, 29 Jul 2022 17:51:20 +0000
Message-ID: <183748.patch.b060076e2125@nixpkgs.nixlore.dev>
In-Reply-To: <183748@nixpkgs.nixlore.dev>
References: <183748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183748/commits/b060076e21257cd46b5bf8e83e1c3efa61187a76
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index d74d0490b409..d2af065cde2b 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -374,7 +374,6 @@ stdenv.mkDerivation {
     + optionalString (libcxx.isLLVM or false) (''
       echo "-isystem ${lib.getDev libcxx}/include/c++/v1" >> $out/nix-support/libcxx-cxxflags
       echo "-stdlib=libc++" >> $out/nix-support/libcxx-ldflags
-    '' + lib.optionalString stdenv.targetPlatform.isLinux ''
       echo "-lc++abi" >> $out/nix-support/libcxx-ldflags
     '')
 
