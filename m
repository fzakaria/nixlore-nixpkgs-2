From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add roswell.
Date: Mon, 26 Apr 2021 18:15:52 +0000
Message-ID: <120763.c827046947@nixpkgs.nixlore.dev>
In-Reply-To: <120763@nixpkgs.nixlore.dev>
References: <120763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120763#issuecomment-827046947
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120763` at 07107bb6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- roswell

  4 suggestions:

- warning: unused-argument

Unused argument: `python3`.
Near pkgs/development/roswell/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchgit, python3, coreutils, automake, gnumake, gnum4,
  |                          ^
```
- warning: unused-argument

Unused argument: `openssl`.
Near pkgs/development/roswell/default.nix:2:52:
```
  |
2 | autoconf, curl, autoreconfHook, makeWrapper, sbcl, openssl}:
  |                                                    ^
```
- warning: unused-argument

Unused argument: `coreutils`.
Near pkgs/development/roswell/default.nix:1:35:
```
  |
1 | { lib, stdenv, fetchgit, python3, coreutils, automake, gnumake, gnum4,
  |                                   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/development/roswell/default.nix:13:3:
```
   |
13 |   configurePhase = "sh bootstrap && ./configure --prefix $out";
   |   ^
```
--------

Result of `nixpkgs-review pr 120763` at 07107bb6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- roswell
