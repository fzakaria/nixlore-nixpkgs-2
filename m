From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhwy: 1.0.5 -> 1.0.7
Date: Fri, 18 Aug 2023 21:32:42 +0000
Message-ID: <249700.c1684456287@nixpkgs.nixlore.dev>
In-Reply-To: <249700@nixpkgs.nixlore.dev>
References: <249700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249700#issuecomment-1684456287
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regressed on `i686-linux`. Pulled upstream fix as:

```diff
--- a/pkgs/development/libraries/libhwy/default.nix
+++ b/pkgs/development/libraries/libhwy/default.nix
@@ -4,6 +4,7 @@
 , ninja
 , gtest
 , fetchFromGitHub
+, fetchpatch
 }:

 stdenv.mkDerivation rec {
@@ -17,6 +18,16 @@ stdenv.mkDerivation rec {
     hash = "sha256-55Mca8dr7jXiUCYxvRPZypOMGGtK9nA0oFuOOCvy6rI=";
   };

+  patches = [
+    # Backport i686 fix:
+    #   https://github.com/google/highway/pull/1664
+    (fetchpatch {
+      name = "i686-float16.patch";
+      url = "https://github.com/google/highway/commit/a23bfa74865fb426596568749ef62d760a011819.patch";
+      hash = "sha256-XlzztOCOZrH9s79k+Y2pVZRjF/Vw0UYGQDsGzVZVULE=";
+    })
+  ];
```
