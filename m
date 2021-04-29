From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.16.13 -> 9.16.15
Date: Thu, 29 Apr 2021 02:14:44 +0000
Message-ID: <121106.c828896702@nixpkgs.nixlore.dev>
In-Reply-To: <121106@nixpkgs.nixlore.dev>
References: <121106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121106#issuecomment-828896702
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121106` at 84b65960 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- dwm-status <https://gist.github.com/392bebcc980bedaa7621a2a9c183c5e8>

  2 packages skipped due to time constraints:

- bind
- dig (dnsutils)

  20 packages built successfully:

- autofs5
- bashSnippets
- blueberry
- cinnamon.cinnamon-common
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.cjs
- cinnamon.nemo
- cinnamon.warpinator
- cinnamon.xapps
- cinnamon.xviewer
- host
- inxi
- monitoring-plugins
- python38Packages.xapp
- python39Packages.xapp
- sssd
- twa
- xed-editor
- xplayer

  3 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/dns/bind/default.nix:1:34:
```
  |
1 | { config, stdenv, lib, fetchurl, fetchpatch
  |                                  ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/dns/bind/default.nix:24:5:
```
   |
24 |     ./remove-mkdir-var.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/dns/bind/default.nix:23:5:
```
   |
23 |     ./dont-keep-configure-flags.patch
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121106` at 84b65960 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- dwm-status <https://gist.github.com/c9c47d273a3ecad1347e4c347fd75b13>

  2 packages skipped due to time constraints:

- bind
- dig (dnsutils)

  25 packages built successfully:

- acme-sh
- autofs5
- bashSnippets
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

  4 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/dns/bind/default.nix:1:34:
```
  |
1 | { config, stdenv, lib, fetchurl, fetchpatch
  |                                  ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/dns/bind/default.nix:23:5:
```
   |
23 |     ./dont-keep-configure-flags.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/dns/bind/default.nix:24:5:
```
   |
24 |     ./remove-mkdir-var.patch
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/dns/bind/default.nix:28:3:
```
   |
28 |   buildInputs = [ libtool libxml2 openssl libuv ]
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
