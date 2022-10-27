From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] phpPackages.composer2nix: init at 0.0.6
Date: Thu, 27 Oct 2022 09:10:04 +0000
Message-ID: <198032.patch.a3613ed0a768@nixpkgs.nixlore.dev>
In-Reply-To: <198032@nixpkgs.nixlore.dev>
References: <198032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198032/commits/a3613ed0a7680a07531056dc1c10ce744d3e2969
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/composer2nix/composer.json   |  5 ++
 .../php-packages/composer2nix/composer.lock   | 60 +++++++++++++++++++
 .../php-packages/composer2nix/default.nix     | 32 ++++++++++
 .../composer2nix/php-packages.nix             | 29 +++++++++
 pkgs/top-level/php-packages.nix               |  4 ++
 5 files changed, 130 insertions(+)
 create mode 100644 pkgs/development/php-packages/composer2nix/composer.json
 create mode 100644 pkgs/development/php-packages/composer2nix/composer.lock
 create mode 100644 pkgs/development/php-packages/composer2nix/default.nix
 create mode 100644 pkgs/development/php-packages/composer2nix/php-packages.nix

diff --git a/pkgs/development/php-packages/composer2nix/composer.json b/pkgs/development/php-packages/composer2nix/composer.json
new file mode 100644
index 000000000000..a715b245c466
--- /dev/null
+++ b/pkgs/development/php-packages/composer2nix/composer.json
@@ -0,0 +1,5 @@
+{
+    "require": {
+        "svanderburg/composer2nix": "^0.0.6"
+    }
+}
diff --git a/pkgs/development/php-packages/composer2nix/composer.lock b/pkgs/development/php-packages/composer2nix/composer.lock
new file mode 100644
index 000000000000..ffa73c64042e
--- /dev/null
+++ b/pkgs/development/php-packages/composer2nix/composer.lock
@@ -0,0 +1,60 @@
+{
+    "_readme": [
+        "This file locks the dependencies of your project to a known state",
+        "Read more about it at https://getcomposer.org/doc/01-basic-usage.md#installing-dependencies",
+        "This file is @generated automatically"
+    ],
+    "content-hash": "2a17273f833d79f19743b3e5eebbb95b",
+    "packages": [
+        {
+            "name": "svanderburg/pndp",
+            "version": "v0.0.4",
+            "source": {
+                "type": "git",
+                "url": "https://github.com/svanderburg/pndp.git",
+                "reference": "bc795b341d95c24bb577e0d7a4a37fde98b1cce8"
+            },
+            "dist": {
+                "type": "zip",
+                "url": "https://api.github.com/repos/svanderburg/pndp/zipball/bc795b341d95c24bb577e0d7a4a37fde98b1cce8",
+                "reference": "bc795b341d95c24bb577e0d7a4a37fde98b1cce8",
+                "shasum": ""
+            },
+            "bin": [
+                "bin/pndp-build"
+            ],
+            "type": "library",
+            "autoload": {
+                "psr-4": {
+                    "PNDP\\": "src/PNDP"
+                }
+            },
+            "notification-url": "https://packagist.org/downloads/",
+            "license": [
+                "MIT"
+            ],
+            "authors": [
+                {
+                    "name": "Sander van der Burg",
+                    "email": "svanderburg@gmail.com",
+                    "homepage": "http://sandervanderburg.nl"
+                }
+            ],
+            "description": "PNDP: An internal DSL for Nix in PHP",
+            "support": {
+                "issues": "https://github.com/svanderburg/pndp/issues",
+                "source": "https://github.com/svanderburg/pndp/tree/v0.0.4"
+            },
+            "time": "2022-02-26T22:15:06+00:00"
+        }
+    ],
+    "packages-dev": [],
+    "aliases": [],
+    "minimum-stability": "stable",
+    "stability-flags": [],
+    "prefer-stable": false,
+    "prefer-lowest": false,
+    "platform": [],
+    "platform-dev": [],
+    "plugin-api-version": "2.1.0"
+}
diff --git a/pkgs/development/php-packages/composer2nix/default.nix b/pkgs/development/php-packages/composer2nix/default.nix
new file mode 100644
index 000000000000..d4b1af1c9855
--- /dev/null
+++ b/pkgs/development/php-packages/composer2nix/default.nix
@@ -0,0 +1,32 @@
+{ pkgs, buildComposerEnv, php, noDev ? true }:
+
+let
+  composer2nixPkg = import ./php-packages.nix {
+    composerEnv = buildComposerEnv;
+    inherit (pkgs) fetchurl fetchgit fetchhg fetchsvn;
+  };
+in buildComposerEnv.buildPackage rec {
+  inherit noDev;
+  inherit (composer2nixPkg) packages devPackages;
+
+  pname = "composer2nix";
+  version = "0.0.6";
+
+  src = ./.;
+
+  executable = true;
+  symlinkDependencies = false;
+
+  # Patch the php file to look for the autoload in the expected place
+  #postInstall = ''
+  #  substituteInPlace $out/bin/composer2nix \
+  #    --replace 'dirname(__FILE__)."/../vendor/autoload.php"' \"$out/share/php/composer2nix-${version}/vendor/autoload.php\"
+  #'';
+
+  meta = with pkgs.lib; {
+    description = "Generate nix expressions to build PHP packages";
+    license = licenses.mit;
+    homepage = "https://github.com/svanderburg/composer2nix";
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/development/php-packages/composer2nix/php-packages.nix b/pkgs/development/php-packages/composer2nix/php-packages.nix
new file mode 100644
index 000000000000..3fa563618402
--- /dev/null
+++ b/pkgs/development/php-packages/composer2nix/php-packages.nix
@@ -0,0 +1,29 @@
+{ composerEnv, fetchurl, fetchgit ? null, fetchhg ? null, fetchsvn ? null }:
+
+let
+  packages = {
+    "svanderburg/composer2nix" = {
+      targetDir = "";
+      src = composerEnv.buildZipPackage {
+        name = "svanderburg-composer2nix-299caca4aac42d7639a42eb4dde951c010f6e91c";
+        src = fetchurl {
+          url = https://api.github.com/repos/svanderburg/composer2nix/zipball/299caca4aac42d7639a42eb4dde951c010f6e91c;
+          sha256 = "sha256-wHPovTvCFXzUNtQ5eOZldL202YNnF0b+Vwl9oz7BZ20=";
+        };
+      };
+    };
+    "svanderburg/pndp" = {
+      targetDir = "";
+      src = composerEnv.buildZipPackage {
+        name = "svanderburg-pndp-bc795b341d95c24bb577e0d7a4a37fde98b1cce8";
+        src = fetchurl {
+          url = https://api.github.com/repos/svanderburg/pndp/zipball/bc795b341d95c24bb577e0d7a4a37fde98b1cce8;
+          sha256 = "sha256-kYjVSck6eLtWbMye7LsCT2d27uJ0rsCC3rNxyZjmhvg=";
+        };
+      };
+    };
+  };
+  devPackages = {};
+in {
+  inherit packages devPackages;
+}
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index e5eb38c32e44..8d8870e1c67f 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -163,6 +163,10 @@ lib.makeScope pkgs.newScope (self: with self; {
 
     composer = callPackage ../development/php-packages/composer { };
 
+    composer2nix = pkgs.callPackage ../development/php-packages/composer2nix {
+      inherit php buildComposerEnv;
+    };
+
     deployer = callPackage ../development/php-packages/deployer { };
 
     grumphp = callPackage ../development/php-packages/grumphp { };
