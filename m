From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: 0.31.3 -> 0.31.4
Date: Thu, 18 Feb 2021 18:37:51 +0000
Message-ID: <113588.c781553433@nixpkgs.nixlore.dev>
In-Reply-To: <113588@nixpkgs.nixlore.dev>
References: <113588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113588#issuecomment-781553433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113588` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

21 packages built:

- aerc
- afew
- alot (python38Packages.alot)
- astroid
- haskellPackages.notmuch
- i3status-rust
- lieer
- meli
- muchsync
- neomutt
- notmuch
- notmuch-addrlookup
- notmuch-mutt
- python37Packages.alot
- python37Packages.notmuch
- python37Packages.notmuch2
- python38Packages.notmuch
- python38Packages.notmuch2
- python39Packages.alot
- python39Packages.notmuch
- python39Packages.notmuch2

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

aerc:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/mailreaders/aerc/default.nix:27:5:
```
   |
27 |     ./runtime-sharedir.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `go`.
Near pkgs/applications/networking/mailreaders/aerc/default.nix:2:3:
```
  |
2 | , go, ncurses, notmuch, scdoc
  |   ^
```
Unused argument: `perl`.
Near pkgs/applications/networking/mailreaders/aerc/default.nix:3:12:
```
  |
3 | , python3, perl, w3m, dante
  |            ^
```
Unused argument: `fetchFromGitHub`.
Near pkgs/applications/networking/mailreaders/aerc/default.nix:4:3:
```
  |
4 | , fetchFromGitHub
  |   ^
```
haskellPackages.notmuch:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/haskell-modules/generic-builder.nix:640:19:
```
    |
640 |   meta = { inherit homepage license platforms; }
    |                   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/haskell-modules/generic-builder.nix:640:3:
```
    |
640 |   meta = { inherit homepage license platforms; }
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

i3status-rust:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/window-managers/i3/status-rust.nix:43:5:
```
   |
43 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

meli:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/mailreaders/meli/default.nix:54:5:
```
   |
54 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

muchsync:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/mailreaders/notmuch/muchsync.nix:20:5:
```
   |
20 |     maintainers = with lib.maintainers; [];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

neomutt:

perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/mailreaders/neomutt/default.nix:19:3:
```
   |
19 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Unused argument: `writeScript`.
Near pkgs/applications/networking/mailreaders/neomutt/default.nix:1:67:
```
  |
1 | { lib, stdenv, fetchFromGitHub, gettext, makeWrapper, tcl, which, writeScript
  |                                                                   ^
```
Unused argument: `runtimeShell`.
Near pkgs/applications/networking/mailreaders/neomutt/default.nix:3:65:
```
  |
3 | , lmdb, libxslt, docbook_xsl, docbook_xml_dtd_42, w3m, mailcap, runtimeShell, sqlite, zlib
  |                                                                 ^
```
Unused argument: `glibcLocales`.
Near pkgs/applications/networking/mailreaders/neomutt/default.nix:4:3:
```
  |
4 | , glibcLocales
  |   ^
```
Unused argument: `fetchpatch`.
Near pkgs/applications/networking/mailreaders/neomutt/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
notmuch-addrlookup:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/mailreaders/notmuch-addrlookup/default.nix:20:3:
```
   |
20 |   installPhase = "install -D notmuch-addrlookup $out/bin/notmuch-addrlookup";
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

notmuch:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/mailreaders/notmuch/default.nix:106:5:
```
    |
106 |     license     = licenses.gpl3;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/mailreaders/notmuch/default.nix:36:3:
```
   |
36 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md

notmuch-mutt:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/mailreaders/notmuch/mutt.nix:42:5:
```
   |
42 |     license     = with licenses; gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/mailreaders/notmuch/mutt.nix:11:3:
```
   |
11 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/mailreaders/notmuch/mutt.nix:11:3:
```
   |
11 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/mailreaders/notmuch/mutt.nix:29:3:
```
   |
29 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

python37Packages.notmuch2:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/notmuch/2.nix:24:5:
```
   |
24 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python37Packages.notmuch:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/notmuch/default.nix:27:5:
```
   |
27 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/notmuch/default.nix:28:5:
```
   |
28 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.notmuch2:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/notmuch/2.nix:24:5:
```
   |
24 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python38Packages.notmuch:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/notmuch/default.nix:27:5:
```
   |
27 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/notmuch/default.nix:28:5:
```
   |
28 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.notmuch2:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/notmuch/2.nix:24:5:
```
   |
24 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python39Packages.notmuch:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/notmuch/default.nix:27:5:
```
   |
27 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/notmuch/default.nix:28:5:
```
   |
28 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
