From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: 23.1.4 -> 23.2.6, 22.3 -> 22.3.4.16, 21.3.8.3 -> 21.3.8.21
Date: Tue, 02 Mar 2021 12:46:46 +0000
Message-ID: <114589.c788883406@nixpkgs.nixlore.dev>
In-Reply-To: <114589@nixpkgs.nixlore.dev>
References: <114589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114589#issuecomment-788883406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114589` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package blacklisted:

- tests.nixos-functions.nixos-test

  1 package failed to build and already failed to build on hydra master:

- tsung: log was empty

25 packages built:

- asls
- cl
- couchdb2
- couchdb3
- ejabberd
- elixir (elixir_1_11)
- elixir_1_10
- elixir_1_7
- elixir_1_8
- elixir_1_9
- erlang (erlangR23)
- erlangR21
- erlangR22
- erlang_javac
- erlang_nox
- erlang_odbc
- erlang_odbc_javac
- lfe (lfe_1_3)
- mercury
- notmuch-bower
- rabbitmq-server
- rebar
- rebar3
- relxExe
- wings

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

cl:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/cl/default.nix:28:3:
```
   |
28 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

couchdb2:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/http/couchdb/2.0.0.nix:55:5:
```
   |
55 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

couchdb3:

warning: unused-argument
Unused argument: `coreutils`.
Near pkgs/servers/http/couchdb/3.nix:2:3:
```
  |
2 | , coreutils, bash, makeWrapper, python3 }:
  |   ^
```
warning: unused-argument
Unused argument: `bash`.
Near pkgs/servers/http/couchdb/3.nix:2:14:
```
  |
2 | , coreutils, bash, makeWrapper, python3 }:
  |              ^
```
warning: unused-argument
Unused argument: `makeWrapper`.
Near pkgs/servers/http/couchdb/3.nix:2:20:
```
  |
2 | , coreutils, bash, makeWrapper, python3 }:
  |                    ^
```
ejabberd:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/xmpp/ejabberd/default.nix:115:5:
```
    |
115 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

erlang_javac:

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'temp > NULL' doesn't match anything in file 'lib/wx/c_src/wxe_impl.cpp'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '`sw_vers -productVersion`' doesn't match anything in file 'make/configure.in'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '-Wl,-no_weak_imports' doesn't match anything in file 'erts/configure.in'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

erlang:

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'temp > NULL' doesn't match anything in file 'lib/wx/c_src/wxe_impl.cpp'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '`sw_vers -productVersion`' doesn't match anything in file 'make/configure.in'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '-Wl,-no_weak_imports' doesn't match anything in file 'erts/configure.in'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

erlang_nox:

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'temp > NULL' doesn't match anything in file 'lib/wx/c_src/wxe_impl.cpp'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '`sw_vers -productVersion`' doesn't match anything in file 'make/configure.in'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '-Wl,-no_weak_imports' doesn't match anything in file 'erts/configure.in'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

erlang_odbc_javac:

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'temp > NULL' doesn't match anything in file 'lib/wx/c_src/wxe_impl.cpp'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '`sw_vers -productVersion`' doesn't match anything in file 'make/configure.in'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '-Wl,-no_weak_imports' doesn't match anything in file 'erts/configure.in'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

erlang_odbc:

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'temp > NULL' doesn't match anything in file 'lib/wx/c_src/wxe_impl.cpp'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '`sw_vers -productVersion`' doesn't match anything in file 'make/configure.in'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '-Wl,-no_weak_imports' doesn't match anything in file 'erts/configure.in'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

erlangR21:

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'temp > NULL' doesn't match anything in file 'lib/wx/c_src/wxe_impl.cpp'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '`sw_vers -productVersion`' doesn't match anything in file 'configure.in'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

erlangR22:

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'temp > NULL' doesn't match anything in file 'lib/wx/c_src/wxe_impl.cpp'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '`sw_vers -productVersion`' doesn't match anything in file 'make/configure.in'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '-Wl,-no_weak_imports' doesn't match anything in file 'erts/configure.in'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

lfe:

warning: attribute-typo
A likely typo in `buildPlugins` argument was found, did you mean `buildFlags`?

Near pkgs/development/beam-modules/build-rebar3.nix:44:5:
```
   |
44 |     buildPlugins = ownPlugins;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/env' doesn't match anything in file '/nix/store/f3m3zr1v23lyxd3ma2s3vl6jhzq4z7bc-lfe-1.3/bin/lfe'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/env' doesn't match anything in file '/nix/store/f3m3zr1v23lyxd3ma2s3vl6jhzq4z7bc-lfe-1.3/bin/lfec'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/env' doesn't match anything in file '/nix/store/f3m3zr1v23lyxd3ma2s3vl6jhzq4z7bc-lfe-1.3/bin/lfedoc'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/env' doesn't match anything in file '/nix/store/f3m3zr1v23lyxd3ma2s3vl6jhzq4z7bc-lfe-1.3/bin/lfescript'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

mercury:

build log of '/nix/store/4yva8k2hv140457xdvyiymaskgvwpb7p-mercury-20.06.1' is not available
error: --- Error --- nix
build log of '/nix/store/4yva8k2hv140457xdvyiymaskgvwpb7p-mercury-20.06.1' is not available
When evaluating attribute ‘mercury’:
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/mercury/default.nix:58:5:
```
   |
58 |     license     = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: patch-phase
`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/compilers/mercury/default.nix:16:3:
```
   |
16 |   patchPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/mercury/default.nix:60:5:
```
   |
60 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

notmuch-bower:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/mailreaders/notmuch-bower/default.nix:33:5:
```
   |
33 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

rabbitmq-server:

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '`dirname $0`/rabbitmq-env' doesn't match anything in file '/nix/store/k094jzvlvdlknkkadzlvrr6ndx6m0dn0-rabbitmq-server-3.8.9/sbin/rabbitmq-server'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

relxExe:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/beam-modules/rebar3-release.nix:73:5:
```
   |
73 |     meta = {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: license-missing
Package is missing a license

Near pkgs/development/beam-modules/rebar3-release.nix:73:5:
```
   |
73 |     meta = {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
warning: unused-argument
Unused argument: `enableDebugInfo`.
Near pkgs/development/beam-modules/rebar3-release.nix:15:3:
```
   |
15 | , enableDebugInfo ? false
   |   ^
```
tsung:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/tsung/default.nix:46:5:
```
   |
46 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

wings:

warning: patch-phase
`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/graphics/wings/default.nix:12:3:
```
   |
12 |   patchPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md
