From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fixed not being able to disable phpdbgSupport
Date: Wed, 24 Feb 2021 10:29:05 +0000
Message-ID: <114175.c784975863@nixpkgs.nixlore.dev>
In-Reply-To: <114175@nixpkgs.nixlore.dev>
References: <114175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114175#issuecomment-784975863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114175` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- php80

14 packages built:

- adminer
- arcanist
- drush
- engelsystem
- icingaweb2
- matomo
- matomo-beta
- nextcloud-news-updater
- phoronix-test-suite
- php (php74)
- php73
- qcachegrind
- wp-cli
- yle-dl

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

arcanist:

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/misc/arcanist/default.nix:39:3:
```
   |
39 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/arcanist/default.nix:44:3:
```
   |
44 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

drush:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/drush/default.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/drush/default.nix:9:5:
```
  |
9 |     license     = licenses.gpl2;
  |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

engelsystem:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/web-apps/engelsystem/default.nix:45:5:
```
   |
45 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Unused argument: `writeText`.
Near pkgs/servers/web-apps/engelsystem/default.nix:1:31:
```
  |
1 | { lib, stdenv, fetchzip, php, writeText, nixosTests }:
  |                               ^
```
Unused argument: `enabled`.
Near pkgs/servers/web-apps/engelsystem/default.nix:5:8:
```
  |
5 |     ({ enabled, all }: with all; [ json filter mysqlnd mysqli pdo pdo_mysql ]);
  |        ^
```
icingaweb2:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/icingaweb2/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/icingaweb2/default.nix:31:5:
```
   |
31 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

phoronix-test-suite:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/phoronix-test-suite/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/phoronix-test-suite/default.nix:30:5:
```
   |
30 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

php:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/php/generic.nix:260:23:
```
    |
260 |           patches = [ ./fix-paths-php7.patch ] ++ extraPatches;
    |                       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `config`.
Near pkgs/development/interpreters/php/generic.nix:8:45:
```
  |
8 |     { callPackage, lib, stdenv, nixosTests, config, fetchurl, makeWrapper
  |                                             ^
```
php73:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/php/generic.nix:260:23:
```
    |
260 |           patches = [ ./fix-paths-php7.patch ] ++ extraPatches;
    |                       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `config`.
Near pkgs/development/interpreters/php/generic.nix:8:45:
```
  |
8 |     { callPackage, lib, stdenv, nixosTests, config, fetchurl, makeWrapper
  |                                             ^
```
qcachegrind:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/analysis/qcachegrind/default.nix:38:5:
```
   |
38 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
