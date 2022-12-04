From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine-staging as input causes evaluation failure for cross-compile from 64bit host to 32bit target
Date: Sun, 04 Dec 2022 05:45:03 +0000
Message-ID: <204403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204403
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having `wine-staging` as an argument to a package which is cross compiled causes an evaluation failure if building with 64-bit host and 32-bit target and wine-staging in nativeBuildInputs.

Since the package is in nativeBuildInputs it should be using the host version and should succeed, however because it is evaluated building fails.

This can be worked around by forcing use of the host version, eg:

```nix
vkd3d-proton-w32 = pkgs.pkgsCross.mingw32.callPackage ./vkd3d-proton {inherit (pkgs) wine-staging;};
```

Trace showing error:

```nix
error: i686 Linux package set can only be used with the x86 family.

       … while evaluating the attribute 'pkgsi686Linux'

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/pkgs/top-level/stage.nix:223:5:

          222|     # Used by wine, firefox with debugging version of Flash, ...
          223|     pkgsi686Linux = if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86 then nixpkgsFun {
             |     ^
          224|       overlays = [ (self': super': {

       … while evaluating 'isDerivation'

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/lib/attrsets.nix:427:18:

          426|   */
          427|   isDerivation = x: x.type or null == "derivation";
             |                  ^
          428|

       … from call site

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/pkgs/top-level/splice.nix:72:12:

           71|         # on to splice them together.
           72|         if lib.isDerivation defaultValue then augmentedValue // spliceReal {
             |            ^
           73|           pkgsBuildBuild = tryGetOutputs valueBuildBuild;

       … while evaluating 'wine-build'

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/pkgs/applications/emulators/wine/default.nix:47:25:

           46|
           47| let wine-build = build: release:
             |                         ^
           48|       lib.getAttr build (callPackage ./packages.nix {

       … from call site

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/pkgs/applications/emulators/wine/default.nix:67:3:

           66| else
           67|   wine-build wineBuild wineRelease
             |   ^

       … while evaluating anonymous lambda

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/pkgs/applications/emulators/wine/default.nix:9:1:

            8| # wine.override { wineBuild = "wine32"; wineRelease = "staging"; };
            9| { lib, stdenv, callPackage, darwin,
             | ^
           10|   wineRelease ? "stable",

       … from call site

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|

       … while evaluating 'makeOverridable'

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/lib/customisation.nix:67:24:

           66|   */
           67|   makeOverridable = f: origArgs:
             |                        ^
           68|     let

       … from call site

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/lib/customisation.nix:168:34:

          167|
          168|     in if missingArgs == [] then makeOverridable f allArgs else throw error;
             |                                  ^
          169|

       … while evaluating 'callPackageWith'

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/lib/customisation.nix:117:35:

          116|   */
          117|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          118|     let

       … from call site

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/pkgs/top-level/wine-packages.nix:5:13:

            4|   fonts = callPackage ../applications/emulators/wine/fonts.nix {};
            5|   minimal = callPackage ../applications/emulators/wine {
             |             ^
            6|     wineRelease = config.wine.release or "stable";

       … while evaluating the attribute 'full'

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/pkgs/top-level/wine-packages.nix:31:3:

           30|
           31|   full = base.override {
             |   ^
           32|     gtkSupport = stdenv.isLinux;

       … while evaluating the attribute 'full.override'

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/pkgs/top-level/all-packages.nix:36629:49:

        36628|
        36629|     inherit (callPackage ./wine-packages.nix {})
             |                                                 ^
        36630|       minimal base full stable stableFull unstable unstableFull staging stagingFull wayland waylandFull fonts;

       … while evaluating 'addMetaAttrs'

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/lib/meta.nix:15:28:

           14|   */
           15|   addMetaAttrs = newAttrs: drv:
             |                            ^
           16|     drv // { meta = (drv.meta or {}) // newAttrs; };

       … from call site

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/pkgs/top-level/all-packages.nix:36640:18:

        36639|
        36640|   wine-staging = lowPrio (winePackages.full.override {
             |                  ^
        36641|     wineRelease = "staging";

       … while evaluating the attribute 'wine-staging'

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/pkgs/top-level/all-packages.nix:36640:3:

        36639|
        36640|   wine-staging = lowPrio (winePackages.full.override {
             |   ^
        36641|     wineRelease = "staging";

       … while evaluating 'isDerivation'

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/lib/attrsets.nix:427:18:

          426|   */
          427|   isDerivation = x: x.type or null == "derivation";
             |                  ^
          428|

       … from call site

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/pkgs/top-level/splice.nix:72:12:

           71|         # on to splice them together.
           72|         if lib.isDerivation defaultValue then augmentedValue // spliceReal {
             |            ^
           73|           pkgsBuildBuild = tryGetOutputs valueBuildBuild;

       … while evaluating 'isDerivation'

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/lib/attrsets.nix:427:18:

          426|   */
          427|   isDerivation = x: x.type or null == "derivation";
             |                  ^
          428|

       … from call site

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/pkgs/stdenv/generic/make-derivation.nix:193:8:

          192|   checkDependencyList' = positions: name: deps: lib.flip lib.imap1 deps (index: dep:
          193|     if lib.isDerivation dep || isNull dep || builtins.typeOf dep == "string" || builtins.typeOf dep == "path" then dep
             |        ^
          194|     else if lib.isList dep then checkDependencyList' ([index] ++ positions) name dep

       … while evaluating anonymous lambda

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/pkgs/stdenv/generic/make-derivation.nix:192:81:

          191|   checkDependencyList = checkDependencyList' [];
          192|   checkDependencyList' = positions: name: deps: lib.flip lib.imap1 deps (index: dep:
             |                                                                                 ^
          193|     if lib.isDerivation dep || isNull dep || builtins.typeOf dep == "string" || builtins.typeOf dep == "path" then dep

       … from call site

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/lib/lists.nix:117:32:

          116|   */
          117|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                ^
          118|

       … while evaluating anonymous lambda

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/lib/lists.nix:117:29:

          116|   */
          117|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                             ^
          118|

       … from call site

       … while evaluating anonymous lambda

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/pkgs/stdenv/generic/make-derivation.nix:212:13:

          211|       (map (drv: drv.__spliced.buildBuild or drv) (checkDependencyList "depsBuildBuild" depsBuildBuild))
          212|       (map (drv: drv.nativeDrv or drv) (checkDependencyList "nativeBuildInputs" nativeBuildInputs
             |             ^
          213|          ++ lib.optional separateDebugInfo' ../../build-support/setup-hooks/separate-debug-info.sh

       … from call site

       … while evaluating 'getOutput'

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/lib/attrsets.nix:598:23:

          597|   */
          598|   getOutput = output: pkg:
             |                       ^
          599|     if ! pkg ? outputSpecified || ! pkg.outputSpecified

       … from call site

       … while evaluating the attribute 'nativeBuildInputs' of the derivation 'vkd3d-proton-x86_64-w64-mingw32-2.7'

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let

       … while evaluating the attribute 'text' of the derivation 'wineprefix-preparer'

       at /nix/store/46v5hkwaa7aadrdn3gadlcx8ckrv3brj-source/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204403
