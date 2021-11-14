From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapnik: 3.1.0 -> unstable-2022-04-14
Date: Sun, 14 Nov 2021 23:00:58 +0000
Message-ID: <146039.c968381144@nixpkgs.nixlore.dev>
In-Reply-To: <146039@nixpkgs.nixlore.dev>
References: <146039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146039#issuecomment-968381144
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does
```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee2d656c8bc..7026b0da1a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18490,7 +18490,14 @@ with pkgs;

   opencl-clang = callPackage ../development/libraries/opencl-clang { };

-  mapnik = callPackage ../development/libraries/mapnik { };
+  mapnik = callPackage ../development/libraries/mapnik {
+    gdal = gdal.override {
+      libgeotiff = libgeotiff.override { proj = proj_7; };
+      libspatialite = libspatialite.override { proj = proj_7; };
+      proj = proj_7;
+    };
+    proj = proj_7;
+  };

   marisa = callPackage ../development/libraries/marisa {};

```
not do the trick? It might at least lead to problems when using other packages that depend on PROJ 8.
