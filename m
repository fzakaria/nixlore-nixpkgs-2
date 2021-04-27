From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Uxplay
Date: Tue, 27 Apr 2021 21:11:34 +0000
Message-ID: <120918.c827933874@nixpkgs.nixlore.dev>
In-Reply-To: <120918@nixpkgs.nixlore.dev>
References: <120918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120918#issuecomment-827933874
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120918` at 270d4ec6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- uxplay

  4 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/uxplay/default.nix:42:5:
```
   |
42 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/servers/uxplay/default.nix:1:16:
```
  |
1 | { lib, stdenv, makeWrapper, fetchFromGitHub, gstreamer, gst-plugins-base, cmake, openssl, avahi, avahi-compat, libplist, gst_all_1, pkg-config }:
  |                ^
```
- warning: unused-argument

Unused argument: `gstreamer`.
Near pkgs/servers/uxplay/default.nix:1:46:
```
  |
1 | { lib, stdenv, makeWrapper, fetchFromGitHub, gstreamer, gst-plugins-base, cmake, openssl, avahi, avahi-compat, libplist, gst_all_1, pkg-config }:
  |                                              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/uxplay/default.nix:30:3:
```
   |
30 |   installPhase = ''
   |   ^
```
