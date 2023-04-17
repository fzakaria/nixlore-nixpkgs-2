From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmad: split headers to "dev" output
Date: Mon, 17 Apr 2023 19:59:39 +0000
Message-ID: <226483.c1512001194@nixpkgs.nixlore.dev>
In-Reply-To: <226483@nixpkgs.nixlore.dev>
References: <226483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226483#issuecomment-1512001194
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/tools/filesystems/mtpfs/default.nix b/pkgs/tools/filesystems/mtpfs/default.nix
index 58c5a8d54a2..cc5b96530d1 100644
--- a/pkgs/tools/filesystems/mtpfs/default.nix
+++ b/pkgs/tools/filesystems/mtpfs/default.nix
@@ -9,9 +9,9 @@ stdenv.mkDerivation rec {
 
   # adding LIBS is a hack, duno why it does not find libid3tag.so by adding buildInputs
   preConfigure = ''
-    export MAD_CFLAGS=${libmad}/include
-    export MAD_LIBS=${libmad}/lib/libmad.so
-    export LIBS=${libid3tag}/lib/libid3tag.so
+    export MAD_CFLAGS=${lib.getDev libmad}/include
+    export MAD_LIBS=${lib.getLib libmad}/lib/libmad.so
+    export LIBS=${lib.getLib libid3tag}/lib/libid3tag.so
   '';
 
   src = fetchurl {
```
