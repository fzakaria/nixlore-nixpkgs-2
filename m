From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cc-wrapper: useGccForLibs for libcxx == null
Date: Mon, 21 Dec 2020 16:50:16 +0000
Message-ID: <107336.patch.708cb80df84d@nixpkgs.nixlore.dev>
In-Reply-To: <107336@nixpkgs.nixlore.dev>
References: <107336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107336/commits/708cb80df84d78492377fc2346c9813a01e83209
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since commit 11302dc1cff7 ("clang, cc-wrapper: Move `--gcc-toolchain`
logic into CC wrapper") --gcc-toolchain was only passed i useGccForLibs
is true. However useGccForLibs is disabled if libcxx is null, which
results in the libcxxStdenv failing, since the linker can't find libgcc
while linking. Remove the condition check for libcxx == null, to let the
wrapper tests pass again.
---
 pkgs/build-support/cc-wrapper/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 9bde058c12dc..aad5c0ada8b5 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -62,7 +62,6 @@ let
     else "";
 
   useGccForLibs = isClang
-    && libcxx == null
     && !(stdenv.targetPlatform.useLLVM or false)
     && !(stdenv.targetPlatform.useAndroidPrebuilt or false)
     && gccForLibs != null;
