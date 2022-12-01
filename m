From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: add usable (overridden) python27
Date: Thu, 01 Dec 2022 23:53:08 +0000
Message-ID: <204023.r1201812940@nixpkgs.nixlore.dev>
In-Reply-To: <204023@nixpkgs.nixlore.dev>
References: <204023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204023#pullrequestreview-1201812940
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugly, but this works to avoid adding the custom `python27` in `all-packages.nix`:

```patch
diff --git a/pkgs/development/misc/resholve/default.nix b/pkgs/development/misc/resholve/default.nix
index 771b85e177a..bc6c7270089 100644
--- a/pkgs/development/misc/resholve/default.nix
+++ b/pkgs/development/misc/resholve/default.nix
@@ -1,16 +1,28 @@
-{ callPackage
-, deNeuteredPy27OnlyForResholve
+{ lib
+, pkgs
+, pkgsBuildHost
 , ...
 }:
 
 let
+  python27' = (pkgs.python27.overrideAttrs (old:
+    {
+      # Overriding `meta.knownVulnerabilities` here, see #201859 for why it exists
+      # In resholve case this will not be a security issue,
+      # since the code should always run inside nix sandbox (when enabled)
+      meta = old.meta // { knownVulnerabilities = [ ]; };
+    }
+  )).override {
+    self = python27';
+    pkgsBuildHost = pkgsBuildHost // { python27 = python27'; };
+  };
+  callPackage = lib.callPackageWith (pkgs // { python27 = python27'; });
   source = callPackage ./source.nix { };
-  deps = callPackage ./deps.nix { python27 = deNeuteredPy27OnlyForResholve; };
+  deps = callPackage ./deps.nix { };
 in
 rec {
   # resholve itself
   resholve = callPackage ./resholve.nix {
-    python27 = deNeuteredPy27OnlyForResholve;
     inherit (source) rSrc version;
     inherit (deps.oil) oildev;
     inherit resholve-utils;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86cde56da9c..e24d1e9130d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15868,10 +15868,6 @@ with pkgs;
     pythonAttr = "python2Full";
     x11Support = true;
   };
-  deNeuteredPy27OnlyForResholve = (python27.overrideAttrs(old: { meta = old.meta // { knownVulnerabilities = []; };})).override {
-    self = deNeuteredPy27OnlyForResholve;
-    pythonAttr = "deNeuteredPy27OnlyForResholve";
-  };
   python27Full = python27.override {
     self = python27Full;
     pythonAttr = "python27Full";
```
