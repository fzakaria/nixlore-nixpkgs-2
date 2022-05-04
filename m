From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: gpu rasterization and hardware acceleration broken
Date: Wed, 04 May 2022 14:12:32 +0000
Message-ID: <137232.c1117363928@nixpkgs.nixlore.dev>
In-Reply-To: <137232@nixpkgs.nixlore.dev>
References: <137232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137232#issuecomment-1117363928
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexjp can you check if this also fixes your issue? Seems a bit more correct than just passing `libGL` only

```patch
diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index ed9f16066b0..775cfa61dfc 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -99,7 +99,7 @@ stdenv.mkDerivation rec {
   dontPatchELF = true;
   doInstallCheck = true;

-  nativeBuildInputs = [ dpkg wrapGAppsHook ];
+  nativeBuildInputs = [ dpkg wrapGAppsHook addOpenGLRunpath  ];

   buildInputs = [
     # needed for GSETTINGS_SCHEMAS_PATH
@@ -128,9 +128,11 @@ stdenv.mkDerivation rec {
       ln -sf $BINARYWRAPPER $out/bin/brave

       for exe in $out/opt/brave.com/brave/{brave,chrome_crashpad_handler}; do
-      patchelf \
-          --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-          --set-rpath "${rpath}" $exe
+          patchelf \
+              --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+              --set-rpath "${rpath}" $exe
+
+          addOpenGLRunpath $exe
       done

       # Fix paths

```
