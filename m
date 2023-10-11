From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: add shared libs
Date: Wed, 11 Oct 2023 15:06:45 +0000
Message-ID: <259725.c1757906837@nixpkgs.nixlore.dev>
In-Reply-To: <259725@nixpkgs.nixlore.dev>
References: <259725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259725#issuecomment-1757906837
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After investigation, `dev` contains lot of reference in `$bin$`, and `bin/llvm-config` contains a reference of `$dev`, thus causing cycling references. A solution is to remove `llvm-config` (and other unnecessary binaries).

I would proposes the following changes
```patch
diff --git a/pkgs/development/compilers/circt/default.nix b/pkgs/development/compilers/circt/default.nix
index f2939ceb53f0..38bd10575332 100644
--- a/pkgs/development/compilers/circt/default.nix
+++ b/pkgs/development/compilers/circt/default.nix
@@ -61,13 +61,6 @@ stdenv.mkDerivation rec {
     substituteInPlace cmake/modules/GenVersionFile.cmake --replace "unknown git version" "${src.rev}"
   '';
 
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out
-    CMAKE_INSTALL_PREFIX=$out cmake --build . --target install --config Release
-    runHook postInstall
-  '';
-
   doCheck = true;
   checkTarget = "check-circt check-circt-integration";
 
@@ -75,6 +68,17 @@ stdenv.mkDerivation rec {
     rev-prefix = "firtool-";
   };
 
+  # Only keep circt-related binaries in $bin/bin
+  # Also note that bin/llvm-config may contain $dev string in its content, causing cycle references between $bin and $dev
+  postInstall = ''
+    mkdir bin-backup
+    mv $bin/bin/{fir,hls}tool $bin/bin/circt-* bin-backup/
+    rm $bin/bin/*
+    mv bin-backup/* $bin/bin
+  '';
+
+  outputs = [ "bin" "lib" "dev" "out" ];
+
   meta = {
     description = "Circuit IR compilers and tools";
     homepage = "https://circt.org/";
```

Now we have
```
$ du -shL result-*
276M    result-bin
94M     result-dev
81M     result-lib
648M    result-out
```

where `result-lib` contains only CIRCT libs and `result-out` contains all libs.
