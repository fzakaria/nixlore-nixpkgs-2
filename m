From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] Remove most python2 packages
Date: Mon, 26 Jul 2021 16:12:21 +0000
Message-ID: <131585.c886838084@nixpkgs.nixlore.dev>
In-Reply-To: <131585@nixpkgs.nixlore.dev>
References: <131585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131585#issuecomment-886838084
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: undefined variable 'rpkg'

       at /home/siraben/.cache/nixpkgs-review/pr-131585/nixpkgs/pkgs/development/tools/fedpkg/default.nix:29:29:

           28|   patches = [ ./fix-paths.patch ];
           29|   propagatedBuildInputs = [ rpkg offtrac urlgrabber fedora_cert ];
             |                             ^
           30|

       … while evaluating 'chooseDevOutputs'

       at /home/siraben/.cache/nixpkgs-review/pr-131585/nixpkgs/lib/attrsets.nix:497:22:

          496|   /* Pick the outputs of packages to place in buildInputs */
          497|   chooseDevOutputs = drvs: builtins.map getDev drvs;
             |                      ^
          498|

       … from call site

       … while evaluating the attribute 'propagatedBuildInputs' of the derivation 'fedpkg-1.29'

       at /home/siraben/.cache/nixpkgs-review/pr-131585/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:203:11:

          202|         // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          203|           name =
             |           ^
          204|             let

       … while evaluating the attribute 'out.outPath'

       at /home/siraben/.cache/nixpkgs-review/pr-131585/nixpkgs/lib/customisation.nix:156:13:

          155|             drvPath = assert condition; drv.${outputName}.drvPath;
          156|             outPath = assert condition; drv.${outputName}.outPath;
             |             ^
          157|           };

       … while querying the derivation named 'fedpkg-1.29'
```
