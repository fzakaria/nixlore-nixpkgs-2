From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.16.12 -> 9.16.13
Date: Mon, 22 Mar 2021 00:44:24 +0000
Message-ID: <117003.c803693995@nixpkgs.nixlore.dev>
In-Reply-To: <117003@nixpkgs.nixlore.dev>
References: <117003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117003#issuecomment-803693995
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 117003` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  1 package failed to build and already failed to build on hydra master:

- dwm-status: log was empty

27 packages built:

- acme-sh
- autofs5
- bashSnippets
- bind
- blueberry
- check-wmiplus
- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.cjs
- cinnamon.nemo
- cinnamon.warpinator
- cinnamon.xapps
- cinnamon.xviewer
- dig (dnsutils)
- host
- inxi
- monitoring-plugins
- nmapsi4
- python38Packages.xapp
- python39Packages.xapp
- sssd
- testssl
- twa
- xed-editor
- xplayer

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

acme-sh:

build log of '/nix/store/m8a0d7d6sbh997w7h07hadzpmd39jv3d-acme.sh-2.8.8' is not available
error: --- Error --- nix
build log of '/nix/store/m8a0d7d6sbh997w7h07hadzpmd39jv3d-acme.sh-2.8.8' is not available
When evaluating attribute ‘acme-sh’:
warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/admin/acme.sh/default.nix:33:5:
```
   |
33 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

autofs5:

build log of '/nix/store/43abf0yqs2pvz9ymakqkawlrkyrrix0h-autofs-5.1.6' is not available
error: --- Error --- nix
build log of '/nix/store/43abf0yqs2pvz9ymakqkawlrkyrrix0h-autofs-5.1.6' is not available
When evaluating attribute ‘autofs5’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/autofs/default.nix:44:3:
```
   |
44 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: build-tools-in-build-inputs
rpcsvc-proto is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/os-specific/linux/autofs/default.nix:39:3:
```
   |
39 |   buildInputs = [ linuxHeaders libtirpc libxml2 kerberos kmod openldap sssd
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

bashSnippets:

build log of '/nix/store/2cwk37clgy0zf92kbil365p2a2c9d8n3-bashSnippets-1.23.0' is not available
error: --- Error --- nix
build log of '/nix/store/2cwk37clgy0zf92kbil365p2a2c9d8n3-bashSnippets-1.23.0' is not available
When evaluating attribute ‘bashSnippets’:
warning: patch-phase
`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/misc/bashSnippets/default.nix:27:3:
```
   |
27 |   patchPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md

bind:

build log of '/nix/store/2qyy8radlvf9559fs4rcxhv0y2167487-bind-9.16.13' is not available
error: --- Error --- nix
build log of '/nix/store/2qyy8radlvf9559fs4rcxhv0y2167487-bind-9.16.13' is not available
When evaluating attribute ‘bind’:
warning: build-tools-in-build-inputs
libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/dns/bind/default.nix:28:3:
```
   |
28 |   buildInputs = [ libtool libxml2 openssl libuv ]
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/servers/dns/bind/default.nix:1:34:
```
  |
1 | { config, stdenv, lib, fetchurl, fetchpatch
  |                                  ^
```
blueberry:

build log of '/nix/store/vybdpw0gjx34c2k1z49wrrfc162dd04v-blueberry-1.4.2' is not available
error: --- Error --- nix
build log of '/nix/store/vybdpw0gjx34c2k1z49wrrfc162dd04v-blueberry-1.4.2' is not available
When evaluating attribute ‘blueberry’:
warning: build-tools-in-build-inputs
util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/bluetooth/blueberry/default.nix:32:3:
```
   |
32 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: unused-argument
Unused argument: `intltool`.
Near pkgs/tools/bluetooth/blueberry/default.nix:8:3:
```
  |
8 | , intltool
  |   ^
```
check-wmiplus:

build log of '/nix/store/0n71y2062mkzlmi114gsjbz5viyv0kqi-check-wmiplus-1.65' is not available
error: --- Error --- nix
build log of '/nix/store/0n71y2062mkzlmi114gsjbz5viyv0kqi-check-wmiplus-1.65' is not available
When evaluating attribute ‘check-wmiplus’:
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/monitoring/plugins/wmiplus/default.nix:74:5:
```
   |
74 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

cinnamon.cinnamon-common:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/cinnamon/cinnamon-common/default.nix:166:5:
```
    |
166 |     license = [ licenses.gpl2 ];
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: build-tools-in-build-inputs
pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/desktops/cinnamon/cinnamon-common/default.nix:73:3:
```
   |
73 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
