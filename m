From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-28
Date: Fri, 13 Oct 2023 08:17:37 +0000
Message-ID: <257792.c1761102956@nixpkgs.nixlore.dev>
In-Reply-To: <257792@nixpkgs.nixlore.dev>
References: <257792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257792#issuecomment-1761102956
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`curl` fails on `aarch64-darwin` with (config.log):
```
configure:23076: checking for connect in libraries
configure:23104: clang -o conftest -Qunused-arguments -O2 -Wno-pointer-bool-conversion -Werror=partial-availability   -framework CoreFoundation -framework CoreServices conftest.c   >&5
ld: framework not found CoreServices
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
configure:23104: $? = 1
```

This diff fixes it, but I can't test `x86_64-darwin`:
```diff
diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index c99f09e7f93a..e9d032736336 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -26,6 +26,8 @@
 , zlibSupport ? true, zlib
 , zstdSupport ? false, zstd
 
+, darwin
+
 # for passthru.tests
 , coeurl
 , curlpp
@@ -70,6 +72,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config perl ];
 
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.CoreServices
+  ];
+
   # Zlib and OpenSSL must be propagated because `libcurl.la' contains
   # "-lz -lssl", which aren't necessary direct build inputs of
   # applications that use Curl.
```
