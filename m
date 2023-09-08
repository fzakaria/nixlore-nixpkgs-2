From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvBootstrapTools: Bundle all *.o files from libc
Date: Fri, 08 Sep 2023 17:20:44 +0000
Message-ID: <253760.r1617946088@nixpkgs.nixlore.dev>
In-Reply-To: <253760@nixpkgs.nixlore.dev>
References: <253760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253760#pullrequestreview-1617946088
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested with
```sh
git apply - <<< $(curl "https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/253760.patch")
nix build ".#freshBootstrapTools.bootstrapFiles.bootstrapTools"
readlink -f result *copy*
```
```diff
diff --git a/pkgs/stdenv/linux/bootstrap-files/x86_64.nix b/pkgs/stdenv/linux/bootstrap-files/x86_64.nix
index bdfa98c89cbc..4c8a72839162 100644
--- a/pkgs/stdenv/linux/bootstrap-files/x86_64.nix
+++ b/pkgs/stdenv/linux/bootstrap-files/x86_64.nix
@@ -2,8 +2,5 @@
 (import ./i686.nix) //
 
 {
-  bootstrapTools = import <nix/fetchurl.nix> {
-    url = "http://tarballs.nixos.org/stdenv-linux/x86_64/c5aabb0d603e2c1ea05f5a93b3be82437f5ebf31/bootstrap-tools.tar.xz";
-    sha256 = "a5ce9c155ed09397614646c9717fc7cd94b1023d7b76b618d409e4fefd6e9d39";
-  };
+  bootstrapTools = builtins.storePath /nix/store/lrpqbgnbcibsvx6w4fvwhppkrp4p0ls9-bootstrap-tools.tar.xz;
 }
```
```sh
git apply - <<< $(curl "https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/252310.patch")
nix build ".#bash" --impure
```

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
