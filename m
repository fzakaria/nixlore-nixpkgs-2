From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptodev: unpin kernel
Date: Wed, 08 Feb 2023 10:07:57 +0000
Message-ID: <215274.c1422344443@nixpkgs.nixlore.dev>
In-Reply-To: <215274@nixpkgs.nixlore.dev>
References: <215274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215274#issuecomment-1422344443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds fails with:
```
Cannot nix-instantiate `cryptodev' because:
error: opening file '/nix/store/ryn8lxprr6f4g3dl1nbjxs58bwafs9fi-pkg-config-wrapper-0.29.2.drv': No such file or directory
       … while evaluating the attribute 'nativeBuildInputs' of the derivation 'linux-config-5.15.92'
       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-evaluator-0/pkgs/stdenv/generic/make-derivation.nix:286:7:
          285|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          286|       name =
             |       ^
          287|         let
       … while evaluating the attribute 'configurePhase' of the derivation 'linux-5.15.92'
       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-evaluator-0/pkgs/stdenv/generic/make-derivation.nix:286:7:
          285|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          286|       name =
             |       ^
          287|         let
       … while evaluating the attribute 'dev.outPath'
       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-evaluator-0/lib/customisation.nix:215:13:
          214|             drvPath = assert condition; drv.${outputName}.drvPath;
          215|             outPath = assert condition; drv.${outputName}.outPath;
             |             ^
          216|           };
       … while evaluating the attribute 'makeFlags' of the derivation 'cryptodev-linux-1.12-5.15.92'
       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-evaluator-0/pkgs/stdenv/generic/make-derivation.nix:286:7:
          285|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          286|       name =
             |       ^
          287|         let
Cannot nix-instantiate `cryptodev.passthru.tests' because:
error: attribute 'tests' in selection path 'cryptodev.passthru.tests' not found

```
