From: "Soner Sayakci" <s.sayakci@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php74Extensions.blackfire: 1.75.0 -> 1.77.0
Date: Thu, 28 Apr 2022 19:55:07 +0000
Message-ID: <170812.patch.2352359ff1fc@nixpkgs.nixlore.dev>
In-Reply-To: <170812@nixpkgs.nixlore.dev>
References: <170812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170812/commits/2352359ff1fc1496ec7fe0fd8813416899e0edaf
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/blackfire/php-probe.nix        | 174 ++++++++++++++++--
 1 file changed, 158 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/tools/misc/blackfire/php-probe.nix b/pkgs/development/tools/misc/blackfire/php-probe.nix
index cffc73b2dce1..7abca124920f 100644
--- a/pkgs/development/tools/misc/blackfire/php-probe.nix
+++ b/pkgs/development/tools/misc/blackfire/php-probe.nix
@@ -11,55 +11,197 @@
 }:
 
 let
+  phpMajor = lib.versions.majorMinor php.version;
   soFile = {
-    "7.3" = "blackfire-20180731";
     "7.4" = "blackfire-20190902";
     "8.0" = "blackfire-20200930";
     "8.1" = "blackfire-20210902";
-  }.${lib.versions.majorMinor php.version} or (throw "Unsupported PHP version.");
-in stdenv.mkDerivation rec {
+  }.${phpMajor} or (throw "Unsupported PHP version.");
+
+  version = "1.77.0";
+
+  hashes = {
+    "x86_64-linux" = {
+      system = "amd64";
+      sha256 = "oC4pANYT2XtF3ju+pT2TCb6iJSlNm6t+Xkawb88xWUo=";
+    };
+    "i686-linux" = {
+      system = "i386";
+      sha256 = "zdebak5RWuPqCJ3eReKjtDLnCXtjtVFnSqvqC4U0+RE=";
+    };
+    "aarch64-linux" = {
+      system = "arm64";
+      sha256 = "5J1JcD/ZFxV0FWaySv037x1xjmCdM/zHiBfmRuCidjs=";
+    };
+    "aarch64-darwin" = {
+      system = "arm64";
+      sha256 = {
+        "7.4" = {
+          normal = "vKOH+yPDyf8KxX0DoEnrp2HXYfDAxVD708MZrRGMEEk=";
+          zts = "cpeOtDRhPA35utai8G1Dosuqhf76hiqvwe+Em9cFhDo=";
+        };
+        "8.0" = {
+          normal = "v6PD1+Ghvtoq1wzAXwqi9elyC9/NwzX0EDdtQtCfeL4=";
+          zts = "Dqs0P8X7ScDJCPYKuqlumnLz4kB7cEOnVbDACQ02sko=";
+        };
+        "8.1" = {
+          normal = "mCZ1avC8FsqYdGYNepeqWgSK2kqVo1E0VjhofxdaSyk=";
+          zts = "zliaM2VbaDEgNBr5ETe1GdYNyTZy5te92LedZiolx/8=";
+        };
+      };
+    };
+    "x86_64-darwin" = {
+      system = "amd64";
+      sha256 = {
+        "7.4" = {
+          normal = "nLsrpRnR9zo3d/a0+TFBlNcAebknpBQc101ysqPs+dU=";
+          zts = "o7R8zmhIOtiNDS8Se3Dog+cn9HyTHzS4jquXdzGQQOU=";
+        };
+        "8.0" = {
+          normal = "Pe2/GNDiS5DuSXCffO0jo5dRl0qkh1RgBVL3JzLwVkQ=";
+          zts = "zu7QgaKbBNQkby7bLv+NKLSIa79UXMONEf171EO+uNE=";
+        };
+        "8.1" = {
+          normal = "3SOlLeLCM4crWY6U+/zmtWmNYg2j0HC/3FWCmCi7lOo=";
+          zts = "GG8s+Pd0K6SEUzRV96Ba2mYfLgQMuGNzRoUtmz9m0NY=";
+        };
+      };
+    };
+  };
+
+  makeSource =
+    {
+      system,
+      phpMajor,
+      ztsSupport,
+    }:
+
+    let
+      isLinux = builtins.match ".+-linux" system != null;
+    in
+    assert !isLinux -> (phpMajor != null && ztsSupport != null);
+    fetchurl {
+      url =
+        if isLinux
+        then "https://packages.blackfire.io/debian/pool/any/main/b/blackfire-php/blackfire-php_${version}_${hashes.${system}.system}.deb"
+        else "https://packages.blackfire.io/homebrew/blackfire-php_${version}-darwin_${hashes.${system}.system}-php${builtins.replaceStrings ["."] [""] phpMajor}${lib.optionalString ztsSupport "-zts"}.tar.gz";
+      sha256 =
+        if isLinux
+        then hashes.${system}.sha256
+        else hashes.${system}.sha256.${phpMajor}.${if ztsSupport then "zts" else "normal"};
+    };
+self = stdenv.mkDerivation rec {
   pname = "php-blackfire";
-  version = "1.75.0";
+  inherit version;
 
-  src = fetchurl {
-    url = "https://packages.blackfire.io/debian/pool/any/main/b/blackfire-php/blackfire-php_${version}_amd64.deb";
-    sha256 = "MsmQJSEr1GOqzw2jq77ZJn13AYqMIGY+yez6dMxyOMo=";
+  src = makeSource {
+    system = stdenv.hostPlatform.system;
+    inherit phpMajor;
+    inherit (php) ztsSupport;
   };
 
-  nativeBuildInputs = [
+  nativeBuildInputs = lib.optionals stdenv.isLinux [
     dpkg
     autoPatchelfHook
   ];
 
-  unpackPhase = ''
-    runHook preUnpack
+  setSourceRoot = if stdenv.isDarwin then "sourceRoot=`pwd`" else null;
 
+  unpackPhase = if stdenv.isLinux then ''
+    runHook preUnpack
     dpkg-deb -x $src pkg
     sourceRoot=pkg
 
     runHook postUnpack
-  '';
+  '' else null;
 
   installPhase = ''
     runHook preInstall
 
-    install -D usr/lib/blackfire-php/amd64/${soFile}${lib.optionalString php.ztsSupport "-zts"}.so $out/lib/php/extensions/blackfire.so
+    if ${ lib.boolToString stdenv.isLinux }
+    then
+        install -D usr/lib/blackfire-php/*/${soFile}${lib.optionalString php.ztsSupport "-zts"}.so $out/lib/php/extensions/blackfire.so
+    else
+        install -D blackfire.so $out/lib/php/extensions/blackfire.so
+    fi
 
     runHook postInstall
   '';
 
   passthru = {
     updateScript = writeShellScript "update-${pname}" ''
+      set -o errexit
       export PATH="${lib.makeBinPath [ curl jq common-updater-scripts ]}"
-      update-source-version "$UPDATE_NIX_ATTR_PATH" "$(curl https://blackfire.io/api/v1/releases | jq .probe.php --raw-output)"
+      NEW_VERSION=$(curl --silent https://blackfire.io/api/v1/releases | jq .probe.php --raw-output)
+
+      if [[ "${version}" = "$NEW_VERSION" ]]; then
+          echo "The new version same as the old version."
+          exit 0
+      fi
+
+      for source in ${lib.concatStringsSep " " (builtins.attrNames passthru.updateables)}; do
+        update-source-version "$UPDATE_NIX_ATTR_PATH.updateables.$source" "0" "${lib.fakeSha256}"
+        update-source-version "$UPDATE_NIX_ATTR_PATH.updateables.$source" "$NEW_VERSION"
+      done
     '';
+
+    # All sources for updating by the update script.
+    updateables =
+      let
+        createName =
+          path:
+
+          builtins.replaceStrings [ "." ] [ "_" ] (lib.concatStringsSep "_" path);
+
+        createSourceParams =
+          path:
+
+          let
+            # The path will be either [«system» sha256], or [«system» sha256 «phpMajor» «zts»],
+            # Let’s skip the sha256.
+            rest = builtins.tail (builtins.tail path);
+          in {
+            system =
+              builtins.head path;
+            phpMajor =
+              if builtins.length rest == 0
+              then null
+              else builtins.head rest;
+            ztsSupport =
+              if builtins.length rest == 0
+              then null
+              else
+                builtins.head (builtins.tail rest) == "zts";
+          };
+
+          createUpdateable =
+            path:
+            _value:
+
+            lib.nameValuePair
+              (createName path)
+              (self.overrideAttrs (attrs: {
+                src = makeSource (createSourceParams path);
+              }));
+
+          hashesOnly =
+            # Filter out all attributes other than hashes.
+            lib.filterAttrsRecursive (name: _value: name != "system") hashes;
+      in
+      builtins.listToAttrs
+        # Collect all leaf attributes (containing hashes).
+        (lib.collect
+          (attrs: attrs ? name)
+          (lib.mapAttrsRecursive createUpdateable hashesOnly));
   };
 
   meta = with lib; {
     description = "Blackfire Profiler PHP module";
     homepage = "https://blackfire.io/";
     license = licenses.unfree;
-    maintainers = with maintainers; [ jtojnar ];
-    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ jtojnar shyim ];
+    platforms = [ "x86_64-linux" "aarch64-linux" "i686-linux" "x86_64-darwin" "aarch64-darwin" ];
   };
-}
+};
+in
+self
