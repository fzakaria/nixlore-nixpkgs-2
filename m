From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-viewer: init at 2.26
Date: Tue, 14 Mar 2023 18:13:52 +0000
Message-ID: <221178.c1468598536@nixpkgs.nixlore.dev>
In-Reply-To: <221178@nixpkgs.nixlore.dev>
References: <221178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221178#issuecomment-1468598536
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me with the following diff applied:

```diff
diff --git a/pkgs/applications/misc/gpu-viewer/default.nix b/pkgs/applications/misc/gpu-viewer/default.nix
index 4f489219454..b40db6e6faf 100644
--- a/pkgs/applications/misc/gpu-viewer/default.nix
+++ b/pkgs/applications/misc/gpu-viewer/default.nix
@@ -11,6 +11,10 @@
 , python3
 , wrapGAppsHook
 , gdk-pixbuf
+, lsb-release
+, glxinfo
+, vdpauinfo
+, clinfo
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -42,15 +46,16 @@ python3.pkgs.buildPythonApplication rec {
     gdk-pixbuf
   ];
 
-  pythonPath = with python3Packages; [
+  propagatedBuildInputs = with python3Packages; [
     pygobject3
     click
   ];
 
-  postFixup = ''
+  postInstall = ''
     rm $out/bin/gpu-viewer
     makeWrapper ${python3.interpreter} $out/bin/gpu-viewer \
-      --prefix PATH : "${lib.makeBinPath [ vulkan-tools ]}" \
+      --chdir "$out/share/gpu-viewer/Files" \
+      --prefix PATH : "${lib.makeBinPath [ clinfo glxinfo lsb-release vdpauinfo vulkan-tools ]}" \
       --add-flags "$out/share/gpu-viewer/Files/GPUViewer.py" \
       --prefix PYTHONPATH : "$PYTHONPATH" \
       ''${makeWrapperArgs[@]} \
```
