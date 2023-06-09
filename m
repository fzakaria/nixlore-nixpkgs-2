From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frida-tools: use fetchPypi from top-level
Date: Fri, 09 Jun 2023 07:25:54 +0000
Message-ID: <236795.c1584102647@nixpkgs.nixlore.dev>
In-Reply-To: <236795@nixpkgs.nixlore.dev>
References: <236795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236795#issuecomment-1584102647
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

      Before this commit eval is broken:
```
      error:
       … while querying the derivation named 'frida-tools-12.1.2'

       … while evaluating the attribute 'out.outPath'

         at /home/tobim/.cache/nixpkgs-review/pr-236795-2/nixpkgs/lib/customisation.nix:215:13:

          214|             drvPath = assert condition; drv.${outputName}.drvPath;
          215|             outPath = assert condition; drv.${outputName}.outPath;
             |             ^
          216|           } //

       … while calling the 'getAttr' builtin

         at //builtin/derivation.nix:19:19: (source not available)

       … while calling the 'derivationStrict' builtin

         at //builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'frida-tools-12.1.2'
         whose name attribute is located at /home/tobim/.cache/nixpkgs-review/pr-236795-2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:303:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'frida-tools-12.1.2'

         at /home/tobim/.cache/nixpkgs-review/pr-236795-2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:347:7:

          346|       depsBuildBuild              = lib.elemAt (lib.elemAt dependencies 0) 0;
          347|       nativeBuildInputs           = lib.elemAt (lib.elemAt dependencies 0) 1;
             |       ^
          348|       depsBuildTarget             = lib.elemAt (lib.elemAt dependencies 0) 2;

       … while calling 'chooseDevOutputs'

         at /home/tobim/.cache/nixpkgs-review/pr-236795-2/nixpkgs/lib/attrsets.nix:959:5:

          958|     # List of packages to pick `dev` outputs from
          959|     drvs:
             |     ^
          960|     builtins.map getDev drvs;

       … from call site

         at /home/tobim/.cache/nixpkgs-review/pr-236795-2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:244:51:

          243|       (map (drv: drv.__spliced.buildBuild or drv) (checkDependencyList "depsBuildBuild" depsBuildBuild))
          244|       (map (drv: drv.__spliced.buildHost or drv) (checkDependencyList "nativeBuildInputs" nativeBuildInputs'))
             |                                                   ^
          245|       (map (drv: drv.__spliced.buildTarget or drv) (checkDependencyList "depsBuildTarget" depsBuildTarget))

       … while calling 'checkDependencyList''

         at /home/tobim/.cache/nixpkgs-review/pr-236795-2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:216:43:

          215|   checkDependencyList = checkDependencyList' [];
          216|   checkDependencyList' = positions: name: deps: lib.flip lib.imap1 deps (index: dep:
             |                                           ^
          217|     if lib.isDerivation dep || dep == null || builtins.typeOf dep == "string" || builtins.typeOf dep == "path" then dep

       … from call site

         at /home/tobim/.cache/nixpkgs-review/pr-236795-2/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:216:49:

          215|   checkDependencyList = checkDependencyList' [];
          216|   checkDependencyList' = positions: name: deps: lib.flip lib.imap1 deps (index: dep:
             |                                                 ^
          217|     if lib.isDerivation dep || dep == null || builtins.typeOf dep == "string" || builtins.typeOf dep == "path" then dep

       … while calling 'flip'

         at /home/tobim/.cache/nixpkgs-review/pr-236795-2/nixpkgs/lib/trivial.nix:138:16:

          137|   */
          138|   flip = f: a: b: f b a;
             |                ^
          139|

       … from call site

         at /home/tobim/.cache/nixpkgs-review/pr-236795-2/nixpkgs/lib/trivial.nix:138:19:

          137|   */
          138|   flip = f: a: b: f b a;
             |                   ^
          139|

       … while calling 'imap1'

         at /home/tobim/.cache/nixpkgs-review/pr-236795-2/nixpkgs/lib/lists.nix:117:14:

          116|   */
          117|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |              ^
          118|

       … from call site

         at /home/tobim/.cache/nixpkgs-review/pr-236795-2/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:181:10:

          180|       pythonRemoveBinBytecodeHook
          181|     ] ++ lib.optionals (lib.hasSuffix "zip" (attrs.src.name or "")) [
             |          ^
          182|       unzip

       … while calling 'optionals'

         at /home/tobim/.cache/nixpkgs-review/pr-236795-2/nixpkgs/lib/lists.nix:301:5:

          300|     # List to return if condition is true
          301|     elems: if cond then elems else [];
             |     ^
          302|

       … from call site

         at /home/tobim/.cache/nixpkgs-review/pr-236795-2/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:181:25:

          180|       pythonRemoveBinBytecodeHook
          181|     ] ++ lib.optionals (lib.hasSuffix "zip" (attrs.src.name or "")) [
             |                         ^
          182|       unzip

       … while calling 'hasSuffix'

         at /home/tobim/.cache/nixpkgs-review/pr-236795-2/nixpkgs/lib/strings.nix:284:5:

          283|     # Input string
          284|     content:
             |     ^
          285|     let

       … from call site

         at /home/tobim/.cache/nixpkgs-review/pr-236795-2/nixpkgs/lib/strings.nix:291:5:

          290|     # to strings and comparing. This was surprising and confusing.
          291|     warnIf
             |     ^
          292|       (isPath suffix)

       … while calling anonymous lambda

         at /home/tobim/.cache/nixpkgs-review/pr-236795-2/nixpkgs/lib/trivial.nix:357:50:

          356|   */
          357|   warnIf = cond: msg: if cond then warn msg else x: x;
             |                                                  ^
          358|

       error: attribute 'fetchPypi' missing

       at /home/tobim/.cache/nixpkgs-review/pr-236795-2/nixpkgs/pkgs/tools/security/frida-tools/default.nix:7:9:

            6|
            7|   src = python3.pkgs.fetchPypi {
             |         ^
            8|     inherit pname version;

```
