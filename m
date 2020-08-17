From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.toPythonModule: also support `overridePythonAttrs`.
Date: Mon, 17 Aug 2020 12:29:47 +0000
Message-ID: <95687.patch.55dbdefef174@nixpkgs.nixlore.dev>
In-Reply-To: <95687@nixpkgs.nixlore.dev>
References: <95687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95687/commits/55dbdefef174c39d7f94107cc144f12a01cffab3
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `overridePythonAttrs` method is for overriding `buildPython*`
builders. Packages that use `toPythonModule` directly are typically
bindings build not using `buildPython*`.

This commit allows also those packages to be overridden with
`overridePythonAttrs`, insteading actually invoking `overrideAttrs`.

The motivation for this is to offer a common user interface for users of
the Python packages set. This way they only need to know about
`overridePythonAttrs` when overriding the builder, and `override` when
overriding the `callPackage` call.

Related RFC https://github.com/NixOS/rfcs/pull/67.
---
 pkgs/top-level/python-packages.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 76e5fd9dcd1b..33daf75120f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -42,7 +42,7 @@ let
       }
       else ff;
 
-  buildPythonPackage = makeOverridablePythonPackage ( makeOverridable (callPackage ../development/interpreters/python/mk-python-derivation.nix {
+  buildPythonPackage = makeOverridablePythonPackage (makeOverridable (callPackage ../development/interpreters/python/mk-python-derivation.nix {
     inherit namePrefix;     # We want Python libraries to be named like e.g. "python3.6-${name}"
     inherit toPythonModule; # Libraries provide modules
   }));
@@ -81,7 +81,9 @@ let
         pythonPath = [ ]; # Deprecated, for compatibility.
         requiredPythonModules = requiredPythonModules drv.propagatedBuildInputs;
       };
-    });
+    }) // {
+      overridePythonAttrs = drv.overrideAttrs;
+    };
 
   # Convert a Python library to an application.
   toPythonApplication = drv:
