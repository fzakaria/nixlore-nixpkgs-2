From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soil: fix dead url, enable on darwin
Date: Thu, 29 Oct 2020 06:07:38 +0000
Message-ID: <101042.c718382272@nixpkgs.nixlore.dev>
In-Reply-To: <101042@nixpkgs.nixlore.dev>
References: <101042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101042#issuecomment-718382272
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah definitely, I wouldn't want to introduce this burden for such little gain. I think the issue is just that the existing makefile isn't written in a very generic way. Alternatively, what about just hard-coding the compile commands? Looks damn ugly, but is quite generic, and doesn't introduce any third-party code.
```diff
diff --git a/pkgs/development/libraries/soil/default.nix b/pkgs/development/libraries/soil/default.nix
index cf0896170c1..acf047cd6ef 100644
--- a/pkgs/development/libraries/soil/default.nix
+++ b/pkgs/development/libraries/soil/default.nix
@@ -10,10 +10,17 @@ stdenv.mkDerivation {
 
   buildInputs = [ unzip mesa libGL libX11 ];
 
-  sourceRoot = "Simple OpenGL Image Library/projects/makefile";
-  preBuild   = "mkdir obj";
-  preInstall = "mkdir -p $out/lib $out/include";
-  makeFlags  = [ "LOCAL=$(out)" ];
+  buildPhase = ''
+    cd src
+    $CC $NIX_CFLAGS_COMPILE -c *.c
+    $AR r libSOIL.a *.o
+    $RANLIB libSOIL.a
+  '';
+  installPhase = ''
+    mkdir -p $out/lib $out/include/SOIL
+    cp libSOIL.a $out/lib/
+    cp SOIL.h $out/include/SOIL/
+  '';
 
   meta = {
     description     = "Simple OpenGL Image Library";
```
