From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] curl: increase coverage of tests by supplying nghttp2 and python3
Date: Mon, 29 Aug 2022 10:21:30 +0000
Message-ID: <188798.patch.5e2a62654734@nixpkgs.nixlore.dev>
In-Reply-To: <188798@nixpkgs.nixlore.dev>
References: <188798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188798/commits/5e2a626547348769b76f2df3843f91a5961cc5b3
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nghttp2 provided previously only as a library. adding to checkInputs
provides nghttpx binary via the PATH. adding python3 as a dependency
shouldn't be an issue as this is only supplied when doCheck = true,
which it usually isn't.
---
 pkgs/tools/networking/curl/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index a62b6c8e27bb..4134624145d2 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -26,13 +26,15 @@
 , zlibSupport ? true, zlib
 , zstdSupport ? false, zstd
 
+# for checks
+, python3
+
 # for passthru.tests
 , coeurl
 , curlpp
 , haskellPackages
 , ocamlPackages
 , phpExtensions
-, python3
 , tests
 , fetchpatch
 }:
@@ -140,6 +142,11 @@ stdenv.mkDerivation (finalAttrs: {
   # they cannot be run concurrently and are a bottleneck
   # tests are available in passthru.tests.withCheck
   doCheck = false;
+  checkInputs = [
+    python3
+    # nghttpx binary needed in PATH for http2 tests
+    nghttp2
+  ];
   preCheck = ''
     patchShebangs tests/
   '' + lib.optionalString stdenv.isDarwin ''
