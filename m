From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpinyin: Enable strictDeps
Date: Tue, 26 Sep 2023 21:17:36 +0000
Message-ID: <257506.patch.ef0d6a7268a3@nixpkgs.nixlore.dev>
In-Reply-To: <257506@nixpkgs.nixlore.dev>
References: <257506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257506/commits/ef0d6a7268a3252570e270d89335c2228161e329
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly doesn't fix cross-compilation which still fails with

```
../utils/storage/gen_binary_files --table-dir ../data
.../bin/bash: line 1: ../utils/storage/gen_binary_files: cannot execute binary file: Exec format error
```
---
 pkgs/development/libraries/libpinyin/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libpinyin/default.nix b/pkgs/development/libraries/libpinyin/default.nix
index ce0b396eed18..2ae333d61ad8 100644
--- a/pkgs/development/libraries/libpinyin/default.nix
+++ b/pkgs/development/libraries/libpinyin/default.nix
@@ -29,11 +29,16 @@ stdenv.mkDerivation rec {
     tar -xzf ${modelData} -C $sourceRoot/data
   '';
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
     glib
     db
-    pkg-config
   ];
 
   meta = with lib; {
