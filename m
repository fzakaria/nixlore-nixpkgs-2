From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenvAdapters: add useMoldLinker
Date: Fri, 17 Feb 2023 04:37:13 +0000
Message-ID: <216383.c1434092142@nixpkgs.nixlore.dev>
In-Reply-To: <216383@nixpkgs.nixlore.dev>
References: <216383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216383#issuecomment-1434092142
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i removed `mold: symlink ld to ld.mold for compat with bintools-wrapper` because its not necessary now

this works and the resulting binaries have `mold 1.10.1 (compatible with GNU ld)`

```diff
diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
index 2bdd49f672f..8976d3314cb 100644
--- a/pkgs/tools/misc/man-db/default.nix
+++ b/pkgs/tools/misc/man-db/default.nix
@@ -12,9 +12,14 @@
 , stdenv
 , zstd
 , autoreconfHook
+, stdenvAdapters
 }:
 
-stdenv.mkDerivation rec {
+let
+  stdenv' = stdenvAdapters.useMoldLinker stdenv;
+in
+
+stdenv'.mkDerivation rec {
   pname = "man-db";
   version = "2.11.1";
```
