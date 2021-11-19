From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchPypi -> fetchFromPyPI
Date: Fri, 19 Nov 2021 20:42:09 +0000
Message-ID: <146564.c974450369@nixpkgs.nixlore.dev>
In-Reply-To: <146564@nixpkgs.nixlore.dev>
References: <146564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146564#issuecomment-974450369
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested it locally. It is failing:

```
error: attribute 'fetchFromPyPI' missing

       at /nix/store/rplkxyhnzsz7cj435ppifx2jlmv9jipj-source/pkgs/development/interpreters/python/default.nix:37:25:

           36|           };
           37|           keep = self: {
             |                         ^
           38|             # TODO maybe only define these here so nothing is needed to be kept in sync.

       … while evaluating the attribute 'src.name'

       at /nix/store/rplkxyhnzsz7cj435ppifx2jlmv9jipj-source/pkgs/development/python-modules/3to2/default.nix:11:3:

           10|
           11|   src = fetchFromPyPI {
             |   ^
           12|     inherit version;

       … while evaluating 'hasSuffix'

       at /nix/store/rplkxyhnzsz7cj435ppifx2jlmv9jipj-source/lib/strings.nix:234:5:

          233|     # Input string
          234|     content:
             |     ^
          235|     let

       … from call site

       at /nix/store/rplkxyhnzsz7cj435ppifx2jlmv9jipj-source/pkgs/development/interpreters/python/mk-python-derivation.nix:127:25:

          126|       pythonRemoveBinBytecodeHook
          127|     ] ++ lib.optionals (lib.hasSuffix "zip" (attrs.src.name or "")) [
             |                         ^
          128|       unzip

       … while evaluating 'optionals'

       at /nix/store/rplkxyhnzsz7cj435ppifx2jlmv9jipj-source/lib/lists.nix:270:5:

          269|     # List to return if condition is true
          270|     elems: if cond then elems else [];
             |     ^
          271|

       … from call site

       at /nix/store/rplkxyhnzsz7cj435ppifx2jlmv9jipj-source/pkgs/development/interpreters/python/mk-python-derivation.nix:127:10:

          126|       pythonRemoveBinBytecodeHook
          127|     ] ++ lib.optionals (lib.hasSuffix "zip" (attrs.src.name or "")) [
             |          ^
          128|       unzip

       … while evaluating 'chooseDevOutputs'

       at /nix/store/rplkxyhnzsz7cj435ppifx2jlmv9jipj-source/lib/attrsets.nix:500:22:

          499|   /* Pick the outputs of packages to place in buildInputs */
          500|   chooseDevOutputs = drvs: builtins.map getDev drvs;
             |                      ^
          501|

       … from call site

       … while evaluating the attribute 'nativeBuildInputs' of the derivation 'python2.7-py3to2-1.1.1'

       at /nix/store/rplkxyhnzsz7cj435ppifx2jlmv9jipj-source/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'drvPath'

       at /nix/store/rplkxyhnzsz7cj435ppifx2jlmv9jipj-source/lib/customisation.nix:163:7:

          162|     in commonAttrs // {
          163|       drvPath = assert condition; drv.drvPath;
             |       ^
          164|       outPath = assert condition; drv.outPath;

```
