From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chibi: 0.9.1 -> 0.10
Date: Tue, 11 May 2021 08:42:35 +0000
Message-ID: <122551.c838086154@nixpkgs.nixlore.dev>
In-Reply-To: <122551@nixpkgs.nixlore.dev>
References: <122551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122551#issuecomment-838086154
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122551` at abce0d8b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- chibi

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/chibi/default.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/development/interpreters/chibi/default.nix:30:3:
```
   |
30 |   fixupPhase = ''
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/env chibi-scheme' doesn't match anything in file '/nix/store/k3l1a3rwq761yfzba2chnj24b3skpsg7-chibi-scheme-0.10/bin/snow-chibi'
Near pkgs/development/interpreters/chibi/default.nix:11:0:
```
   |
11 |     description = "Small Footprint Scheme for use as a C Extension Language";
   | ^
```
--------

Result of `nixpkgs-review pr 122551` at abce0d8b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- chibi

  3 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/env chibi-scheme' doesn't match anything in file '/nix/store/s92ws87m6pd00hqr8m2an10f4ihc4nlh-chibi-scheme-0.10/bin/snow-chibi'
Near pkgs/development/interpreters/chibi/default.nix:11:0:
```
   |
11 |     description = "Small Footprint Scheme for use as a C Extension Language";
   | ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/chibi/default.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/development/interpreters/chibi/default.nix:30:3:
```
   |
30 |   fixupPhase = ''
   |   ^
```
