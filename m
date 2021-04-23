From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] googleearth-pro: fix xkb keyboard and use nixpkgs libs
Date: Fri, 23 Apr 2021 20:48:46 +0000
Message-ID: <120449.c825917548@nixpkgs.nixlore.dev>
In-Reply-To: <120449@nixpkgs.nixlore.dev>
References: <120449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120449#issuecomment-825917548
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120449` at db069817 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- googleearth-pro

  2 suggestions:

- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/applications/misc/googleearth-pro/default.nix:101:3:
```
    |
101 |   fixupPhase = ''
    |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/googleearth-pro/default.nix:62:3:
```
   |
62 |   installPhase =''
   |   ^
```
