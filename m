From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php74Extensions.blackfire: 1.75.0 -> 1.77.0
Date: Thu, 28 Apr 2022 23:30:15 +0000
Message-ID: <170812.r957063162@nixpkgs.nixlore.dev>
In-Reply-To: <170812@nixpkgs.nixlore.dev>
References: <170812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170812#pullrequestreview-957063162
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the update script we could use something like this:

```patch
diff --git a/pkgs/development/tools/misc/blackfire/php-probe.nix b/pkgs/development/tools/misc/blackfire/php-probe.nix
index ec909d54bed..4a7b56a8999 100644
--- a/pkgs/development/tools/misc/blackfire/php-probe.nix
+++ b/pkgs/development/tools/misc/blackfire/php-probe.nix
@@ -19,62 +19,85 @@ let
   }.${phpMajor} or (throw "Unsupported PHP version.");
 
   version = "1.77.0";
-  zts = if php.ztsSupport then "zts" else "normal";
-  sources = {
+
+  hashes = {
     "x86_64-linux" = {
-      url = "https://packages.blackfire.io/debian/pool/any/main/b/blackfire-php/blackfire-php_${version}_amd64.deb";
-      sha256 = "sha256-oC4pANYT2XtF3ju+pT2TCb6iJSlNm6t+Xkawb88xWUo";
+      system = "amd64";
+      sha256 = "oC4pANYT2XtF3ju+pT2TCb6iJSlNm6t+Xkawb88xWUo=";
     };
     "i686-linux" = {
-      url = "https://packages.blackfire.io/debian/pool/any/main/b/blackfire-php/blackfire-php_${version}_i386.deb";
-      sha256 = "sha256-zdebak5RWuPqCJ3eReKjtDLnCXtjtVFnSqvqC4U0+RE";
+      system = "i386";
+      sha256 = "zdebak5RWuPqCJ3eReKjtDLnCXtjtVFnSqvqC4U0+RE=";
     };
     "aarch64-linux" = {
-      url = "https://packages.blackfire.io/debian/pool/any/main/b/blackfire-php/blackfire-php_${version}_arm64.deb";
-      sha256 = "sha256-5J1JcD/ZFxV0FWaySv037x1xjmCdM/zHiBfmRuCidjs";
+      system = "arm64";
+      sha256 = "5J1JcD/ZFxV0FWaySv037x1xjmCdM/zHiBfmRuCidjs=";
     };
     "aarch64-darwin" = {
-      url = "https://packages.blackfire.io/homebrew/blackfire-php_${version}-darwin_arm64-php${builtins.replaceStrings ["."] [""] phpMajor}${lib.optionalString php.ztsSupport "-zts"}.tar.gz";
+      system = "arm64";
       sha256 = {
         "7.4" = {
-          normal = "bca387fb23c3c9ff0ac57d03a049eba761d761f0c0c550fbd3c319ad118c1049";
-          zts = "72978eb434613c0df9bad6a2f06d43a2cbaa85fefa862aafc1ef849bd705843a";
+          normal = "vKOH+yPDyf8KxX0DoEnrp2HXYfDAxVD708MZrRGMEEk=";
+          zts = "cpeOtDRhPA35utai8G1Dosuqhf76hiqvwe+Em9cFhDo=";
         };
         "8.0" = {
-          normal = "bfa3c3d7e1a1beda2ad70cc05f0aa2f5e9720bdfcdc335f410376d42d09f78be";
-          zts = "0eab343fc5fb49c0c908f60abaa96e9a72f3e2407b7043a755b0c0090d36b24a";
+          normal = "v6PD1+Ghvtoq1wzAXwqi9elyC9/NwzX0EDdtQtCfeL4=";
+          zts = "Dqs0P8X7ScDJCPYKuqlumnLz4kB7cEOnVbDACQ02sko=";
         };
         "8.1" = {
-          normal = "9826756af0bc16ca9874660d7a97aa5a048ada4a95a351345638687f175a4b29";
-          zts = "ce589a33655b683120341af91137b519d60dc93672e6d7bdd8b79d662a25c7ff";
+          normal = "mCZ1avC8FsqYdGYNepeqWgSK2kqVo1E0VjhofxdaSyk=";
+          zts = "zliaM2VbaDEgNBr5ETe1GdYNyTZy5te92LedZiolx/8=";
         };
       };
     };
     "x86_64-darwin" = {
-      url = "https://packages.blackfire.io/homebrew/blackfire-php_${version}-darwin_amd64-php${builtins.replaceStrings ["."] [""] phpMajor}${lib.optionalString php.ztsSupport "-zts"}.tar.gz";
+      system = "amd64";
       sha256 = {
         "7.4" = {
-          normal = "9cbb2ba519d1f73a3777f6b4f9314194d70079b927a4141cd74d72b2a3ecf9d5";
-          zts = "a3b47cce68483ad88d0d2f127b70e883e727f47c931f34b88eab9777319040e5";
+          normal = "nLsrpRnR9zo3d/a0+TFBlNcAebknpBQc101ysqPs+dU=";
+          zts = "o7R8zmhIOtiNDS8Se3Dog+cn9HyTHzS4jquXdzGQQOU=";
         };
         "8.0" = {
-          normal = "3dedbf18d0e24b90ee49709f7ced23a39751974aa48754600552f72732f05644";
-          zts = "ceeed081a29b04d4246f2edb2eff8d28b4886bbf545cc38d11fd7bd443beb8d1";
+          normal = "Pe2/GNDiS5DuSXCffO0jo5dRl0qkh1RgBVL3JzLwVkQ=";
+          zts = "zu7QgaKbBNQkby7bLv+NKLSIa79UXMONEf171EO+uNE=";
         };
         "8.1" = {
-          normal = "dd23a52de2c233872b598e94fbfce6b5698d620da3d070bfdc55829828bb94ea";
-          zts = "186f2cf8f7742ba484533455f7a05ada661f2e040cb8637346852d9b3f66d0d6";
+          normal = "3SOlLeLCM4crWY6U+/zmtWmNYg2j0HC/3FWCmCi7lOo=";
+          zts = "GG8s+Pd0K6SEUzRV96Ba2mYfLgQMuGNzRoUtmz9m0NY=";
         };
       };
     };
   };
-in stdenv.mkDerivation rec {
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
   inherit version;
 
-  src = fetchurl {
-      url = sources.${stdenv.hostPlatform.system}.url;
-      sha256 = if stdenv.isLinux then sources.${stdenv.hostPlatform.system}.sha256 else sources.${stdenv.hostPlatform.system}.sha256.${phpMajor}.${zts};
+  src = makeSource {
+    system = stdenv.hostPlatform.system;
+    inherit phpMajor;
+    inherit (php) ztsSupport;
   };
 
   nativeBuildInputs = lib.optionals stdenv.isLinux [
@@ -107,9 +130,69 @@ in stdenv.mkDerivation rec {
 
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
@@ -119,4 +202,6 @@ in stdenv.mkDerivation rec {
     maintainers = with maintainers; [ jtojnar shyim ];
     platforms = [ "x86_64-linux" "aarch64-linux" "i686-linux" "x86_64-darwin" "aarch64-darwin" ];
   };
-}
+};
+in
+self
```

Could probably be cleaned up a lot.
