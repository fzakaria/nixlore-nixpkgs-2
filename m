From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Fri, 10 Nov 2023 21:08:21 +0000
Message-ID: <160346.c1806436779@nixpkgs.nixlore.dev>
In-Reply-To: <160346@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#issuecomment-1806436779
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest changes reformat the builder to something that is easier to understand and reduces the scope in which `with` gets used.

The `src` variable is no longer mandatory, given that you could also pass `srcs`, but that would require overriding the `installPhase`, which is something we can allow.


```patch
diff --git a/pkgs/servers/home-assistant/build-custom-component/default.nix b/pkgs/servers/home-assistant/build-custom-component/default.nix
index 79b385f318c0..05b7c2d4b039 100644
--- a/pkgs/servers/home-assistant/build-custom-component/default.nix
+++ b/pkgs/servers/home-assistant/build-custom-component/default.nix
@@ -6,30 +6,33 @@
 { pname
 , version
 , format ? "other"
-, src
 , ...
 }@args:
 
-with home-assistant.python.pkgs; let
+let
   manifestRequirementsCheckHook = import ./manifest-requirements-check-hook.nix {
     inherit makeSetupHook;
     inherit (home-assistant) python;
   };
-in buildPythonPackage ({
-  inherit pname version format src;
+in
+home-assistant.python.pkgs.buildPythonPackage (
+  {
+    inherit format;
 
-  nativeCheckInputs = [
-    importlib-metadata
-    manifestRequirementsCheckHook
-    packaging
-  ] ++ (args.nativeCheckInputs or []);
+    installPhase = ''
+      runHook preInstall
 
-  installPhase = ''
-    runHook preInstall
+      mkdir $out
+      cp -r $src/custom_components/ $out/
 
-    mkdir $out
-    cp -r $src/custom_components/ $out/
+      runHook postInstall
+    '';
 
-    runHook postInstall
-  '';
-} // builtins.removeAttrs args [ "nativeCheckInputs" ])
+    nativeCheckInputs = with home-assistant.python.pkgs; [
+      importlib-metadata
+      manifestRequirementsCheckHook
+      packaging
+    ] ++ (args.nativeCheckInputs or []);
+
+  } // builtins.removeAttrs args [ "nativeCheckInputs" ]
+)
diff --git a/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.nix b/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.nix
index 99849e700115..76317c9d0bc8 100644
--- a/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.nix
+++ b/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.nix
@@ -2,12 +2,10 @@
 , makeSetupHook
 }:
 
-let
-  pythonCheckInterpreter = python.interpreter;
-in makeSetupHook {
+makeSetupHook {
   name = "manifest-requirements-check-hook";
   substitutions = {
-    inherit pythonCheckInterpreter;
+    pythonCheckInterpreter = python.interpreter;
     checkManifest = ./check_manifest.py;
   };
 } ./manifest-requirements-check-hook.sh
