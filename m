From: "Gabriella Gonzalez" <gabriella@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.mkDerivation: Remove Darwin dynamic libraries workaround
Date: Thu, 01 Dec 2022 17:16:54 +0000
Message-ID: <203963.patch.8ef469ae756a@nixpkgs.nixlore.dev>
In-Reply-To: <203963@nixpkgs.nixlore.dev>
References: <203963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203963/commits/8ef469ae756aedce5f5686ca2a03c3e922c74009
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround that this change deletes was initially
contributed in #25537 to mitigate #22810 until a more
permanent solution could be devised.  That more permanent
solution was eventually contributed in #27536, which
now obviates the initial workaround, so this change removes it.
---
 .../haskell-modules/generic-builder.nix       | 31 -------------------
 1 file changed, 31 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index bf1f2c387ad9..cf042b0c5348 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -375,37 +375,6 @@ stdenv.mkDerivation ({
       fi
   '' + ''
     done
-  ''
-  # only use the links hack if we're actually building dylibs. otherwise, the
-  # "dynamic-library-dirs" point to nonexistent paths, and the ln command becomes
-  # "ln -s $out/lib/links", which tries to recreate the links dir and fails
-  + (optionalString (stdenv.isDarwin && (enableSharedLibraries || enableSharedExecutables)) ''
-    # Work around a limit in the macOS Sierra linker on the number of paths
-    # referenced by any one dynamic library:
-    #
-    # Create a local directory with symlinks of the *.dylib (macOS shared
-    # libraries) from all the dependencies.
-    local dynamicLinksDir="$out/lib/links"
-    mkdir -p $dynamicLinksDir
-
-    # Unprettify all package conf files before reading/writing them
-    for d in "$packageConfDir/"*; do
-      # gawk -i inplace seems to strip the last newline
-      gawk -f ${unprettyConf} "$d" > tmp
-      mv tmp "$d"
-    done
-
-    for d in $(grep '^dynamic-library-dirs:' "$packageConfDir"/* | cut -d' ' -f2- | tr ' ' '\n' | sort -u); do
-      for lib in "$d/"*.{dylib,so}; do
-        # Allow overwriting because C libs can be pulled in multiple times.
-        ln -sf "$lib" "$dynamicLinksDir"
-      done
-    done
-    # Edit the local package DB to reference the links directory.
-    for f in "$packageConfDir/"*.conf; do
-      sed -i "s,dynamic-library-dirs: .*,dynamic-library-dirs: $dynamicLinksDir," "$f"
-    done
-  '') + ''
     ${ghcCommand}-pkg --${packageDbFlag}="$packageConfDir" recache
 
     runHook postSetupCompilerEnvironment
